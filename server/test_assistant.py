import io
import json
import unittest
from unittest.mock import patch

from server.assistant import _validate_proposal, application

_TOKEN = "example-test-access-token-only"


def _request(*, method="POST", token=_TOKEN, data=None, origin=None):
    raw = json.dumps(data if data is not None else {"content": "3 × 12 squats"}).encode()
    environ = {
        "REQUEST_METHOD": method,
        "PATH_INFO": "/analyze",
        "CONTENT_TYPE": "application/json",
        "CONTENT_LENGTH": str(len(raw)),
        "wsgi.input": io.BytesIO(raw),
        "HTTP_AUTHORIZATION": f"Bearer {token}",
    }
    if origin is not None:
        environ["HTTP_ORIGIN"] = origin
    result = {}

    def start_response(status, headers):
        result.update(status=status, headers=dict(headers))

    result["body"] = b"".join(application(environ, start_response))
    return result


@patch.dict("os.environ", {
    "MOVE_ACCESS_TOKEN": _TOKEN,
    "OPENAI_API_KEY": "test-key",
    "MOVE_OPENAI_MODEL": "test-model",
    "MOVE_WEB_ORIGIN": "https://move.example",
})
class AssistantTest(unittest.TestCase):
    @patch("server.assistant._workout")
    def test_rejects_invalid_requests_before_calling_provider(self, provider):
        self.assertTrue(_request(token="invalid")["status"].startswith("401"))
        self.assertTrue(_request(data={"content": ""})["status"].startswith("400"))
        self.assertTrue(_request(origin="https://untrusted.example")["status"].startswith("403"))
        provider.assert_not_called()

    @patch("server.assistant._workout")
    def test_returns_proposal_after_authentication(self, provider):
        proposal = {"title": "Squats", "summary": "One exercise", "exercises": []}
        provider.return_value = proposal
        result = _request()
        self.assertEqual(result["status"], "200 OK")
        self.assertEqual(json.loads(result["body"]), proposal)
        self.assertEqual(result["headers"]["Cache-Control"], "no-store")
        provider.assert_called_once_with("3 × 12 squats", "test-key", "test-model")

    def test_validates_exercise_boundaries(self):
        proposal = {
            "title": "Squats",
            "summary": "One exercise",
            "exercises": [{"name": "Squat", "sets": 3, "target": 501, "unit": "reps", "restSeconds": 20}],
        }
        with self.assertRaises(ValueError):
            _validate_proposal(proposal)

    def test_approved_web_origin_preflight(self):
        result = _request(method="OPTIONS", origin="https://move.example")
        self.assertEqual(result["status"], "204 No Content")
        self.assertEqual(result["headers"]["Access-Control-Allow-Origin"], "https://move.example")


if __name__ == "__main__":
    unittest.main()
