import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:move/features/team_training/data/team_training_repository.dart';
import 'package:move/features/team_training/presentation/plan_editor.dart';
import 'package:move/features/team_training/presentation/template_editor.dart';
import 'package:move/l10n/generated/app_localizations.dart';
import 'package:move_client/move_client.dart' as api;
import 'package:serverpod_client/serverpod_client.dart' show UuidValue;

const _org = '10000000-0000-4000-8000-000000000001';
const _item = '10000000-0000-4000-8000-000000000002';
const _version = '10000000-0000-4000-8000-000000000003';
const _slot = '10000000-0000-4000-8000-000000000004';

void main() {
  testWidgets(
    'template builder publishes the selected exercise and prescription',
    (tester) async {
      final repository = _TrainingRepository();
      addTearDown(repository.close);
      await _open(tester, TemplateEditor(_org, repository));
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Title'),
        'Strength A',
      );
      await _tap(tester, 'Add exercise');
      await _tap(tester, 'Bench press');
      await tester.enterText(find.widgetWithText(TextFormField, 'Sets'), '4');
      await tester.enterText(find.widgetWithText(TextFormField, 'Target'), '8');
      await _tap(tester, 'Publish version');

      expect(repository.templateTitle, 'Strength A');
      final line = repository.prescription.single;
      expect(
        (line.exerciseId.toString(), line.sets, line.target),
        (_item, 4, 8),
      );
    },
  );

  testWidgets('plan version edits keep slot identity and add recovery days', (
    tester,
  ) async {
    final repository = _TrainingRepository();
    addTearDown(repository.close);
    final initial = api.PlanRevision(
      id: UuidValue.fromString(_version),
      version: 1,
      title: 'Press program',
      notes: '',
      publishedAt: DateTime.utc(2026, 11, 30),
      slots: [
        api.PlanSlot(
          slotId: UuidValue.fromString(_slot),
          dayOffset: 0,
          templateVersionId: UuidValue.fromString(_version),
          title: 'Bench day',
        ),
      ],
    );
    final root = api.WorkoutPublication(
      id: UuidValue.fromString(_item),
      versionId: initial.id,
      version: 1,
      title: initial.title,
      archived: false,
      editable: true,
    );
    await _open(
      tester,
      PlanEditor(_org, repository, publication: root, initial: initial),
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Program day'),
      '2',
    );
    await _tap(tester, 'Add rest day');
    await _tap(tester, 'Publish version');

    expect(repository.previousVersion, 1);
    final [workout, rest] = repository.slots;
    expect((workout.slotId.toString(), workout.dayOffset), (_slot, 1));
    expect((rest.templateVersionId, rest.dayOffset), (null, 2));
  });
}

Future<void> _open(WidgetTester tester, Widget page) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) {
            return TextButton(
              onPressed: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => page)),
              child: const Text('Open builder'),
            );
          },
        ),
      ),
    ),
  );
  await _tap(tester, 'Open builder');
}

Future<void> _tap(WidgetTester tester, String text) async {
  final target = find.text(text);
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

final class _TrainingRepository extends TeamTrainingRepository {
  _TrainingRepository() : this._(api.Client('http://localhost:9080/'));
  _TrainingRepository._(this.client) : super(client);
  final api.Client client;
  String? templateTitle;
  int? previousVersion;
  List<api.PrescriptionInput> prescription = [];
  List<api.PlanSlot> slots = [];

  void close() => client.close();

  @override
  Future<List<api.ExerciseView>> exercises(
    String org,
    int offset, {
    api.ExerciseCategoryView? category,
    bool archived = false,
  }) async => [
    api.ExerciseView(
      id: UuidValue.fromString(_item),
      name: 'Bench press',
      instructions: 'Press slowly',
      equipment: 'Bench',
      archived: false,
      editable: true,
      revision: 1,
    ),
  ];

  @override
  Future<void> publishTemplate(
    String org,
    api.WorkoutPublication? previous,
    String title,
    String notes,
    List<api.PrescriptionInput> exercises,
  ) async {
    templateTitle = title;
    prescription = exercises;
  }

  @override
  Future<void> publishPlan(
    String org,
    api.WorkoutPublication? previous,
    String title,
    String notes,
    List<api.PlanSlot> slots,
  ) async {
    previousVersion = previous?.version;
    this.slots = List.of(slots);
  }
}
