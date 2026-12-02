import 'package:move_client/move_client.dart' as api;
import 'package:move_workout_core/workout.dart';
import 'package:move_workout_core/workout_snapshot.dart';
import 'package:serverpod_client/serverpod_client.dart';
import 'package:test/test.dart';

Future<void> verifyTeamTraining({
  required api.Client coach,
  required api.Client owner,
  required api.Client member,
  required api.Client outsider,
  required UuidValue org,
  required UuidValue coachId,
  required UuidValue memberId,
  required UuidValue unlinkedId,
}) async {
  final category = await coach.exerciseLibrary.saveCategory(
    org,
    null,
    0,
    'Strength',
    false,
  );
  await expectLater(
    owner.exerciseLibrary.saveCategory(org, null, 0, 'strength', false),
    _rejected('categoryExists'),
  );
  await expectLater(
    member.exerciseLibrary.saveCategory(org, null, 0, 'Member change', false),
    _rejected('forbidden'),
  );
  await expectLater(
    coach.exerciseLibrary.saveExercise(
      org,
      null,
      0,
      category.id,
      'Press',
      'Press up',
      'Bench',
      'http://example.test/press',
      false,
    ),
    _rejected('invalidMediaUrl'),
  );
  final exercise = await coach.exerciseLibrary.saveExercise(
    org,
    null,
    0,
    category.id,
    'Press',
    'Press up slowly',
    'Bench',
    'https://example.test/press',
    false,
  );
  expect(
    (await member.exerciseLibrary.listExercises(
      org,
      categoryId: category.id,
      includeArchived: false,
      offset: 0,
    )).single.editable,
    isFalse,
  );
  await expectLater(
    coach.exerciseLibrary.saveCategory(
      org,
      category.id,
      category.revision,
      'Strength',
      true,
    ),
    _rejected('categoryHasExercises'),
  );
  await expectLater(
    outsider.exerciseLibrary.listExercises(
      org,
      categoryId: null,
      includeArchived: false,
      offset: 0,
    ),
    _rejected('forbidden'),
  );

  final line = api.PrescriptionInput(
    exerciseId: exercise.id,
    sets: 2,
    target: 5,
    unit: 'reps',
    restSeconds: 0,
  );
  final template = await coach.workoutTemplates.publishTemplate(
    org,
    null,
    0,
    'Press day',
    'First release',
    [line],
  );
  await coach.exerciseLibrary.saveExercise(
    org,
    exercise.id,
    exercise.revision,
    category.id,
    'Press',
    'Pause before pressing',
    'Bench',
    null,
    false,
  );
  final template2 = await coach.workoutTemplates.publishTemplate(
    org,
    template.id,
    1,
    'Press day II',
    'Second release',
    [line.copyWith(target: 8)],
  );
  await expectLater(
    coach.workoutTemplates.publishTemplate(
      org,
      template.id,
      1,
      'Stale version',
      '',
      [line],
    ),
    _rejected('workoutVersionConflict'),
  );
  final first = await coach.workoutTemplates.templateDetails(
    org,
    template.versionId,
  );
  expect(first.exercises.single.instructions, 'Press up slowly');
  expect(first.exercises.single.mediaUrl, 'https://example.test/press');
  expect(
    (await coach.workoutTemplates.templateHistory(
      org,
      template.id,
      offset: 0,
    )).map((x) => x.version),
    [2, 1],
  );

  final firstDay = api.PlanSlot(
    slotId: const Uuid().v4obj(),
    dayOffset: 0,
    templateVersionId: template.versionId,
    title: '',
  );
  final secondDay = api.PlanSlot(
    slotId: const Uuid().v4obj(),
    dayOffset: 1,
    templateVersionId: template.versionId,
    title: '',
  );
  final restDay = api.PlanSlot(
    slotId: const Uuid().v4obj(),
    dayOffset: 2,
    title: 'Recovery',
  );
  await expectLater(
    coach.workoutPlans.publishPlan(org, null, 0, 'Invalid plan', '', [
      firstDay,
      restDay.copyWith(dayOffset: 0),
    ]),
    _rejected('invalidPlanSlots'),
  );
  final plan = await coach.workoutPlans.publishPlan(
    org,
    null,
    0,
    'Press program',
    'Training and recovery',
    [firstDay, secondDay, restDay],
  );
  await expectLater(
    member.workoutPlans.planDetails(org, plan.versionId),
    _rejected('forbidden'),
  );

  final now = DateTime.now().toUtc();
  final today = dayKey(now);
  final tomorrow = dayKey(now.add(const Duration(days: 1)));
  final request = const Uuid().v4obj();
  await expectLater(
    coach.teamScheduling.assignPlan(
      org,
      unlinkedId,
      plan.versionId,
      today,
      const Uuid().v4obj(),
    ),
    _rejected('forbidden'),
  );
  final program = await coach.teamScheduling.assignPlan(
    org,
    memberId,
    plan.versionId,
    today,
    request,
  );
  expect(
    (await coach.teamScheduling.assignPlan(
      org,
      memberId,
      plan.versionId,
      today,
      request,
    )).id,
    program.id,
  );
  expect(
    (await member.teamScheduling.listPrograms(
      org,
      null,
      offset: 0,
    )).single.editable,
    isFalse,
  );
  var schedule = await member.teamScheduling.listSchedule(
    org,
    null,
    upcoming: true,
    offset: 0,
  );
  expect(schedule.map((x) => x.status), ['scheduled', 'scheduled', 'restDay']);
  final firstWorkout = schedule.first;
  final nextWorkout = schedule[1];

  final plan2 = await coach.workoutPlans.publishPlan(
    org,
    plan.id,
    1,
    'Press program II',
    '',
    [
      firstDay.copyWith(templateVersionId: template2.versionId),
      secondDay.copyWith(templateVersionId: template2.versionId),
      restDay,
    ],
  );
  expect(
    (await coach.workoutPlans.planHistory(
      org,
      plan.id,
      offset: 0,
    )).map((x) => x.version),
    [2, 1],
  );
  expect(
    (await owner.workoutPlans.planDetails(
      org,
      plan.versionId,
    )).slots.first.templateVersionId,
    template.versionId,
  );
  expect(
    (await coach.teamScheduling.updateProgram(
      org,
      program.id,
      program.revision,
    )).versionId,
    plan2.versionId,
  );
  schedule = await member.teamScheduling.listSchedule(
    org,
    null,
    upcoming: true,
    offset: 0,
  );
  expect(schedule.first.id, firstWorkout.id);
  expect(schedule.first.title, 'Press day');
  expect(schedule[1].id, nextWorkout.id);
  expect(schedule[1].title, 'Press day II');
  expect(schedule[1].day, tomorrow);

  final todayDetail = await member.teamScheduling.scheduledWorkout(
    org,
    firstWorkout.id,
  );
  expect(todayDetail.exercises!.single.equipment, 'Bench');
  await expectLater(
    owner.teamExecution.openWorkout(org, firstWorkout.id),
    _rejected('forbidden'),
  );
  var state = await member.teamExecution.openWorkout(org, firstWorkout.id);
  final started = decodeWorkout(state.payload)
      .withProgress(status: WorkoutStatus.inProgress, startedAt: now);
  state = await member.teamExecution.saveProgress(
    org,
    firstWorkout.id,
    state.revision,
    encodeWorkout(started),
  );
  await expectLater(
    coach.teamScheduling.reviseSchedule(
      org,
      firstWorkout.id,
      state.revision,
      tomorrow,
    ),
    _rejected('workoutScheduleLocked'),
  );
  final logged = decodeWorkout(state.payload)
      .withProgress(status: WorkoutStatus.inProgress, loggedSets: [1]);
  state = await member.teamExecution.saveProgress(
    org,
    firstWorkout.id,
    state.revision,
    encodeWorkout(logged),
  );
  final ended = decodeWorkout(state.payload).withProgress(
    status: WorkoutStatus.partial,
    endedAt: DateTime.now().toUtc(),
  );
  state = await member.teamExecution.saveProgress(
    org,
    firstWorkout.id,
    state.revision,
    encodeWorkout(ended),
  );
  expect(decodeWorkout(state.payload).loggedSets, [1]);
  expect(
    (await member.teamScheduling.scheduledWorkout(org, firstWorkout.id)).status,
    'partial',
  );

  final extraRequest = const Uuid().v4obj();
  final extra = await coach.teamScheduling.scheduleWorkout(
    org,
    memberId,
    template2.versionId,
    tomorrow,
    extraRequest,
  );
  expect(
    (await coach.teamScheduling.scheduleWorkout(
      org,
      memberId,
      template2.versionId,
      tomorrow,
      extraRequest,
    )).id,
    extra.id,
  );
  await coach.teamScheduling.reviseSchedule(
    org,
    extra.id,
    extra.revision,
    dayKey(now.add(const Duration(days: 5))),
  );
  final moved = await coach.teamScheduling.scheduledWorkout(org, extra.id);
  await coach.teamScheduling.reviseSchedule(
    org,
    moved.id,
    moved.revision,
    null,
  );
  await expectLater(
    member.teamScheduling.scheduledWorkout(org, moved.id),
    _rejected('forbidden'),
  );

  await owner.trainers.removeAssignment(org, coachId, memberId);
  await expectLater(
    coach.teamScheduling.listSchedule(org, memberId, upcoming: true, offset: 0),
    _rejected('forbidden'),
  );
  expect(
    (await member.teamScheduling.scheduledWorkout(org, firstWorkout.id)).status,
    'partial',
  );
}

Matcher _rejected(String code) =>
    throwsA(isA<api.MoveException>().having((e) => e.code, 'code', code));
