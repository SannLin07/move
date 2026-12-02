import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../workouts/workout.dart';

final class WorkoutProposal {
  WorkoutProposal({
    required this.title,
    required List<Exercise> exercises,
    required this.summary,
  }) : exercises = List.unmodifiable(exercises);

  final String title;
  final List<Exercise> exercises;
  final String summary;
}

final class WorkoutAssistant {
  WorkoutAssistant({this.endpoint});

  final Uri? endpoint;

  static const maxContentLength = 8000;

  WorkoutProposal analyzeLocally(String source) {
    final text = _validateSource(source);
    final exercises = <Exercise>[];
    for (final part in text.split(
      RegExp(r'[,;\n.!]+|\band\b', caseSensitive: false),
    )) {
      if (exercises.length == 40) {
        break;
      }
      final line = part.trim().replaceFirst(RegExp(r'^[•*\-]+\s*'), '');
      final setsFirst = _setsFirst.firstMatch(line);
      final exerciseFirst = _exerciseFirst.firstMatch(line);
      final simple = _simple.firstMatch(line);
      final (name, sets, target, unit) = switch ((
        setsFirst,
        exerciseFirst,
        simple,
      )) {
        (_, final RegExpMatch match, _) => (
          match[1],
          match[2],
          match[3],
          match[4],
        ),
        (final RegExpMatch match, _, _) => (
          match[4],
          match[1],
          match[2],
          match[3],
        ),
        (_, _, final RegExpMatch match) => (match[3], '1', match[1], match[2]),
        _ => (null, null, null, null),
      };
      if (name == null || sets == null || target == null) {
        continue;
      }
      final (value, exerciseUnit) = _target(int.parse(target), unit);
      final exercise = Exercise(
        name: _titleCase(name),
        sets: int.parse(sets),
        target: value,
        unit: exerciseUnit,
      );
      if (exercise.isValid) {
        exercises.add(exercise);
      }
    }
    final day = RegExp(
      r'\bweek\s+(\d{1,2})\s*[,–—-]?\s*day\s+(\d{1,2})\b',
      caseSensitive: false,
    ).firstMatch(text);
    final sets = exercises.fold(0, (total, exercise) => total + exercise.sets);
    return WorkoutProposal(
      title: day == null
          ? 'Facebook workout'
          : 'Week ${day[1]} · Day ${day[2]}',
      exercises: exercises,
      summary: exercises.isEmpty
          ? 'The preview could not identify a set or rep pattern. Add the exercises from the original post below.'
          : 'Found ${exercises.length} ${exercises.length == 1 ? 'exercise' : 'exercises'} and $sets ${sets == 1 ? 'set' : 'sets'}. Compare the draft with the original post and fill in any missing instructions.',
    );
  }

  Future<WorkoutProposal> analyzeOnline(
    String source,
    String accessToken,
  ) async {
    final uri = endpoint;
    final text = _validateSource(source);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      throw const WorkoutFailure(
        'The online assistant endpoint is unavailable.',
      );
    }
    final client = http.Client();
    try {
      final request = http.Request('POST', uri)
        ..followRedirects = false
        ..headers.addAll({
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        })
        ..body = jsonEncode({'content': text});
      final response = await client
          .send(request)
          .timeout(const Duration(seconds: 35));
      if (response.statusCode == 401 || response.statusCode == 403) {
        throw const WorkoutFailure('Check your assistant access code.');
      }
      if (response.statusCode != 200) {
        throw const WorkoutFailure(
          'The assistant is unavailable. Try the local preview.',
        );
      }
      final buffer = BytesBuilder(copy: false);
      await response.stream
          .timeout(const Duration(seconds: 8))
          .forEach((chunk) {
            if (buffer.length + chunk.length > 64 * 1024) {
              throw const FormatException(
                'Assistant response exceeds the limit.',
              );
            }
            buffer.add(chunk);
          })
          .timeout(const Duration(seconds: 10));
      return _decodeProposal(jsonDecode(utf8.decode(buffer.takeBytes())));
    } on TimeoutException {
      throw const WorkoutFailure(
        'The assistant timed out. Try the local preview.',
      );
    } on http.ClientException {
      throw const WorkoutFailure(
        'Could not reach the assistant. Try the local preview.',
      );
    } on FormatException {
      throw const WorkoutFailure(
        'The assistant returned an unreadable draft. Try the local preview.',
      );
    } finally {
      client.close();
    }
  }

  WorkoutProposal _decodeProposal(Object? data) {
    if (data
        case {
          'title': final String title,
          'summary': final String summary,
          'exercises': final List<Object?> entries,
        }
        when title.trim().isNotEmpty &&
            title.length <= 80 &&
            summary.trim().isNotEmpty &&
            summary.length <= 900 &&
            entries.length <= 40) {
      final exercises = <Exercise>[];
      for (final item in entries) {
        switch (item) {
          case {
                'name': final String name,
                'sets': final int sets,
                'target': final int target,
                'unit': final String unit,
                'restSeconds': final int rest,
              }
              when unit == 'reps' || unit == 'seconds':
            final exercise = Exercise(
              name: name.trim(),
              sets: sets,
              target: target,
              unit: ExerciseUnit.values.byName(unit),
              restSeconds: rest,
            );
            if (!exercise.isValid) {
              throw const FormatException('Invalid exercise.');
            }
            exercises.add(exercise);
          default:
            throw const FormatException('Invalid exercise structure.');
        }
      }
      return WorkoutProposal(
        title: title.trim(),
        exercises: exercises,
        summary: summary.trim(),
      );
    }
    throw const FormatException('Invalid workout draft.');
  }

  String _validateSource(String raw) {
    final text = raw.trim();
    if (text.isEmpty || text.length > maxContentLength) {
      throw const WorkoutFailure(
        'Enter between 1 and 8,000 characters of workout instructions.',
      );
    }
    return text;
  }

  static final _setsFirst = RegExp(
    r'\b(\d{1,3})\s*(?:sets?\s*(?:of|[x×])?\s*|[x×]\s*)(\d{1,4})\s*(?:(reps?|seconds?|secs?|s|minutes?|mins?)\b\s*)?(?:of\s+)?([a-z][a-z\s\-’\x27]{1,79})$',
    caseSensitive: false,
  );
  static final _exerciseFirst = RegExp(
    r'^([a-z][a-z\s\-’\x27]{1,79}?)\s*[:–—-]?\s+(\d{1,3})\s*(?:sets?\s*(?:of|[x×])?\s*|[x×]\s*)(\d{1,4})\s*(reps?|seconds?|secs?|s|minutes?|mins?)?$',
    caseSensitive: false,
  );
  static final _simple = RegExp(
    r'^(?:do\s+)?(\d{1,4})\s*(?:(reps?|seconds?|secs?|s|minutes?|mins?)\b\s*)?(?:of\s+)?([a-z][a-z\s\-’\x27]{1,79})$',
    caseSensitive: false,
  );

  (int, ExerciseUnit) _target(int target, String? unit) {
    final value = unit?.toLowerCase();
    if (value?.startsWith('min') ?? false) {
      return (target * 60, ExerciseUnit.seconds);
    }
    if (value?.startsWith('s') ?? false) {
      return (target, ExerciseUnit.seconds);
    }
    return (target, ExerciseUnit.reps);
  }

  String _titleCase(String raw) {
    final text = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    return text.isEmpty ? text : '${text[0].toUpperCase()}${text.substring(1)}';
  }
}
