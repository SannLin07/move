import 'package:a2ui_core/a2ui_core.dart';
import 'package:a2ui_flutter/a2ui_flutter.dart';
import 'package:a2ui_flutter/basic_catalog.dart';
import 'package:flutter/material.dart';

import 'workout_assistant.dart';

/// Renders assistant output as text. MOVE. owns the A2UI catalog and messages.
class ProposalSummary extends StatefulWidget {
  const ProposalSummary({required this.proposal, super.key});
  final WorkoutProposal proposal;

  @override
  State<ProposalSummary> createState() => _ProposalSummaryState();
}

class _ProposalSummaryState extends State<ProposalSummary> {
  static const _catalogId =
      'https://move.invalid/catalogs/workout-explanation.json';
  static final _catalog = basicCatalog().derive(
    catalogId: _catalogId,
    components: ['Text'],
    functions: [],
  );

  late final MessageProcessor<ComponentImplementation> _processor;
  SurfaceModel<ComponentImplementation>? _surface;

  @override
  void initState() {
    super.initState();
    _processor = MessageProcessor<ComponentImplementation>(
      catalogs: [_catalog],
    );
    final subscription = _processor.model.onSurfaceCreated.subscribe(
      (surface) => _surface = surface,
    );
    try {
      _processor.processMessages([
        {
          'version': '1.0',
          'createSurface': {
            'surfaceId': 'explanation',
            'catalogId': _catalogId,
          },
        },
        {
          'version': '1.0',
          'updateComponents': {
            'surfaceId': 'explanation',
            'components': [
              {
                'id': 'root',
                'component': 'Text',
                'text': {'@path': '/summary'},
              },
            ],
          },
        },
        _summaryMessage,
      ]);
    } on A2uiError catch (failure) {
      _surface = null;
      debugPrint('Workout explanation could not render (${failure.code}).');
    } finally {
      subscription.unsubscribe();
    }
  }

  Map<String, Object?> get _summaryMessage => {
    'version': '1.0',
    'updateDataModel': {
      'surfaceId': 'explanation',
      'path': '/summary',
      'value': widget.proposal.summary,
    },
  };

  @override
  void didUpdateWidget(covariant ProposalSummary oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_surface != null &&
        oldWidget.proposal.summary != widget.proposal.summary) {
      _processor.processMessages([_summaryMessage]);
    }
  }

  @override
  void dispose() {
    _processor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => switch (_surface) {
    final SurfaceModel<ComponentImplementation> surface => A2uiSurface(
      surface: surface,
    ),
    null => Text(widget.proposal.summary),
  };
}
