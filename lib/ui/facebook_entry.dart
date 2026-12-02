import 'package:flutter/material.dart';

import '../assistant/workout_assistant.dart';
import '../workouts/workout.dart';
import '../workouts/workout_controller.dart';
import 'design.dart';
import 'workout_editor.dart';

class FacebookEntry extends StatefulWidget {
  const FacebookEntry({
    required this.controller,
    required this.assistant,
    super.key,
  });

  final WorkoutController controller;
  final WorkoutAssistant assistant;

  @override
  State<FacebookEntry> createState() => _FacebookEntryState();
}

class _FacebookEntryState extends State<FacebookEntry> {
  static const example =
      'Week 1, Day 1. Do 3 sets of 10 push-ups, 3 sets of 15 squats, and 2 × 30 seconds of plank.';
  final _form = GlobalKey<FormState>();
  final _content = TextEditingController();
  final _youtube = TextEditingController();
  bool _working = false;
  String? _error;

  Future<void> _analyze({bool online = false}) async {
    if (_working || !(_form.currentState?.validate() ?? false)) {
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _working = true;
      _error = null;
    });
    final text = _content.text;
    final tutorial = youtubeUri(_youtube.text);
    try {
      String? accessToken;
      if (online) {
        accessToken = await showDialog<String>(
          context: context,
          builder: (_) =>
              _AssistantConsent(host: widget.assistant.endpoint!.host),
        );
        if (!mounted || accessToken == null) {
          return;
        }
      }
      final proposal = accessToken == null
          ? widget.assistant.analyzeLocally(text)
          : await widget.assistant.analyzeOnline(text, accessToken);
      if (!mounted) {
        return;
      }
      final saved = await openWorkoutEditor(
        context,
        widget.controller,
        proposal: proposal,
        tutorial: tutorial,
        sourceText: text,
      );
      if (mounted && saved == true) {
        _content.clear();
        _youtube.clear();
        showNotice(context, 'Workout added to your plan.');
      }
    } on WorkoutFailure catch (error) {
      if (mounted) {
        setState(() => _error = error.message);
      }
    } finally {
      if (mounted) {
        setState(() => _working = false);
      }
    }
  }

  @override
  void dispose() {
    _content.dispose();
    _youtube.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Panel(
    child: Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              IconTile(Icons.post_add_rounded),
              SizedBox(width: 12),
              Expanded(child: SectionTitle('Add to your workout plan')),
            ],
          ),
          const SizedBox(height: 11),
          const Text(
            'Turn your saved Facebook workout posts into organized exercises.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _content,
            enabled: !_working,
            minLines: 3,
            maxLines: 6,
            maxLength: WorkoutAssistant.maxContentLength,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Facebook content',
              hintText:
                  'Paste the workout instructions copied from your Facebook group.',
              counterText: '',
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Paste some workout instructions first.'
                : null,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: _working
                  ? null
                  : () {
                      if (_content.text.trim().isEmpty) {
                        _content.text = example;
                        return;
                      }
                      showDialog<void>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Example workout post'),
                          content: const Text(example),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
              child: const Text('See example'),
            ),
          ),
          const SizedBox(height: 4),
          TextFormField(
            controller: _youtube,
            enabled: !_working,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              labelText: 'YouTube tutorial link (optional)',
              hintText: 'Paste YouTube URL',
              prefixIcon: Icon(Icons.link_rounded),
            ),
            validator: validateTutorial,
          ),
          const SizedBox(height: 16),
          if (_error case final String message) InlineError(message),
          FilledButton.icon(
            onPressed: _working ? null : _analyze,
            icon: const Icon(Icons.auto_awesome, size: 19),
            label: Text(
              _working ? 'Review in progress…' : 'Analyze workout content',
            ),
          ),
          if (widget.assistant.endpoint != null)
            TextButton(
              onPressed: _working ? null : () => _analyze(online: true),
              child: const Text('Analyze with online assistant'),
            ),
        ],
      ),
    ),
  );
}

class _AssistantConsent extends StatefulWidget {
  const _AssistantConsent({required this.host});
  final String host;

  @override
  State<_AssistantConsent> createState() => _AssistantConsentState();
}

class _AssistantConsentState extends State<_AssistantConsent> {
  final _token = TextEditingController();

  @override
  void dispose() {
    _token.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Analyze with online assistant'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your pasted workout text will be sent to ${widget.host} and its model provider. Your tutorial link stays on your device.',
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _token,
            obscureText: true,
            autocorrect: false,
            enableSuggestions: false,
            decoration: const InputDecoration(
              labelText: 'Assistant access code',
            ),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _token.text.trim().isEmpty
            ? null
            : () => Navigator.pop(context, _token.text.trim()),
        child: const Text('Send for analysis'),
      ),
    ],
  );
}
