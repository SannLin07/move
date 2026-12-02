import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:move_client/move_client.dart' as api;
import 'package:move_workout_core/workout_snapshot.dart';

import '../../../app/bootstrap/server_client.dart';
import '../../../workouts/workout.dart';
import '../../../workouts/workout_store.dart';

final teamTrainingProvider = Provider<TeamTrainingRepository>(
  (ref) => TeamTrainingRepository(ref.watch(serverClientProvider)),
);

class TeamTrainingRepository {
  TeamTrainingRepository(this._rpc);
  final api.Client _rpc;

  Future<List<api.ExerciseCategoryView>> categories(
    String org,
    int offset, {
    bool archived = false,
  }) => serverRequest(
    () => _rpc.exerciseLibrary.listCategories(
      uuid(org),
      includeArchived: archived,
      offset: offset,
    ),
  );

  Future<void> saveCategory(
    String org,
    api.ExerciseCategoryView? category,
    String name,
    bool archived,
  ) => serverRequest(() async {
    await _rpc.exerciseLibrary.saveCategory(
      uuid(org),
      category?.id,
      category?.revision ?? 0,
      name,
      archived,
    );
  });

  Future<List<api.ExerciseView>> exercises(
    String org,
    int offset, {
    api.ExerciseCategoryView? category,
    bool archived = false,
  }) => serverRequest(
    () => _rpc.exerciseLibrary.listExercises(
      uuid(org),
      categoryId: category?.id,
      includeArchived: archived,
      offset: offset,
    ),
  );

  Future<void> saveExercise(
    String org,
    api.ExerciseView? previous,
    String? categoryId,
    String name,
    String instructions,
    String equipment,
    String media,
    bool archived,
  ) => serverRequest(() async {
    await _rpc.exerciseLibrary.saveExercise(
      uuid(org),
      previous?.id,
      previous?.revision ?? 0,
      categoryId == null ? null : uuid(categoryId),
      name,
      instructions,
      equipment,
      media.isEmpty ? null : media,
      archived,
    );
  });

  Future<List<api.WorkoutPublication>> templates(
    String org,
    int offset, {
    bool archived = false,
  }) => serverRequest(
    () => _rpc.workoutTemplates.listTemplates(
      uuid(org),
      includeArchived: archived,
      offset: offset,
    ),
  );

  Future<List<api.WorkoutPublication>> plans(
    String org,
    int offset, {
    bool archived = false,
  }) => serverRequest(
    () => _rpc.workoutPlans.listPlans(
      uuid(org),
      includeArchived: archived,
      offset: offset,
    ),
  );

  Future<List<api.WorkoutPublication>> history(
    String org,
    api.WorkoutPublication record,
    bool plan,
    int offset,
  ) => serverRequest(
    () => plan
        ? _rpc.workoutPlans.planHistory(uuid(org), record.id, offset: offset)
        : _rpc.workoutTemplates.templateHistory(
            uuid(org),
            record.id,
            offset: offset,
          ),
  );

  Future<api.TemplateRevision> template(
    String org,
    api.WorkoutPublication model,
  ) => serverRequest(
    () => _rpc.workoutTemplates.templateDetails(uuid(org), model.versionId),
  );

  Future<api.PlanRevision> plan(String org, api.WorkoutPublication model) =>
      serverRequest(
        () => _rpc.workoutPlans.planDetails(uuid(org), model.versionId),
      );

  Future<void> publishTemplate(
    String org,
    api.WorkoutPublication? previous,
    String title,
    String notes,
    List<api.PrescriptionInput> exercises,
  ) => serverRequest(() async {
    await _rpc.workoutTemplates.publishTemplate(
      uuid(org),
      previous?.id,
      previous?.version ?? 0,
      title,
      notes,
      exercises,
    );
  });

  Future<void> publishPlan(
    String org,
    api.WorkoutPublication? previous,
    String title,
    String notes,
    List<api.PlanSlot> slots,
  ) => serverRequest(() async {
    await _rpc.workoutPlans.publishPlan(
      uuid(org),
      previous?.id,
      previous?.version ?? 0,
      title,
      notes,
      slots,
    );
  });

  Future<void> archivePublication(
    String org,
    api.WorkoutPublication previous, {
    required bool plan,
  }) => serverRequest(
    () => plan
        ? _rpc.workoutPlans.archivePlan(
            uuid(org),
            previous.id,
            previous.version,
            !previous.archived,
          )
        : _rpc.workoutTemplates.archiveTemplate(
            uuid(org),
            previous.id,
            previous.version,
            !previous.archived,
          ),
  );

  Future<List<api.MemberView>> members(String org, int offset) => serverRequest(
    () => _rpc.teamScheduling.listCoachingMembers(uuid(org), offset: offset),
  );

  Future<List<api.TeamWorkoutView>> schedule(
    String org,
    String? member,
    int offset,
    bool upcoming,
  ) => serverRequest(
    () => _rpc.teamScheduling.listSchedule(
      uuid(org),
      member == null ? null : uuid(member),
      upcoming: upcoming,
      offset: offset,
    ),
  );

  Future<api.TeamWorkoutView> workout(String org, String id) => serverRequest(
    () => _rpc.teamScheduling.scheduledWorkout(uuid(org), uuid(id)),
  );

  Future<void> scheduleWorkout(
    String org,
    String member,
    api.WorkoutPublication template,
    String day,
    String request,
  ) => serverRequest(() async {
    await _rpc.teamScheduling.scheduleWorkout(
      uuid(org),
      uuid(member),
      template.versionId,
      day,
      uuid(request),
    );
  });

  Future<void> reviseWorkout(
    String org,
    api.TeamWorkoutView workout,
    String? day,
  ) => serverRequest(
    () => _rpc.teamScheduling.reviseSchedule(
      uuid(org),
      workout.id,
      workout.revision,
      day,
    ),
  );

  Future<List<api.ProgramView>> programs(
    String org,
    String? member,
    int offset,
  ) => serverRequest(
    () => _rpc.teamScheduling.listPrograms(
      uuid(org),
      member == null ? null : uuid(member),
      offset: offset,
    ),
  );

  Future<void> assignPlan(
    String org,
    String member,
    api.WorkoutPublication plan,
    String day,
    String request,
  ) => serverRequest(() async {
    await _rpc.teamScheduling.assignPlan(
      uuid(org),
      uuid(member),
      plan.versionId,
      day,
      uuid(request),
    );
  });

  Future<void> updateProgram(String org, api.ProgramView program) =>
      serverRequest(() async {
        await _rpc.teamScheduling.updateProgram(
          uuid(org),
          program.id,
          program.revision,
        );
      });

  WorkoutStore execution(String org, String id) =>
      _TeamExecutionStore(_rpc, org, id);
}

final class _TeamExecutionStore implements WorkoutStore {
  _TeamExecutionStore(this._rpc, this._organization, this._workout);
  final api.Client _rpc;
  final String _organization, _workout;
  int? _revision;

  @override
  Future<List<Workout>> load() => serverRequest(() async {
    final state = await _rpc.teamExecution.openWorkout(
      uuid(_organization),
      uuid(_workout),
    );
    final workout = decodeWorkout(state.payload);
    _revision = state.revision;
    return [workout];
  });

  @override
  Future<void> write(List<Workout> changed) => serverRequest(() async {
    final revision = _revision;
    if (revision == null ||
        changed.length != 1 ||
        changed.single.id != _workout) {
      throw const WorkoutFailure(
        'Reload this team workout before saving progress.',
      );
    }
    final result = await _rpc.teamExecution.saveProgress(
      uuid(_organization),
      uuid(_workout),
      revision,
      encodeWorkout(changed.single),
    );
    _revision = result.revision;
  });

  @override
  Future<void> clear() async =>
      throw const WorkoutFailure('Team workouts are managed in the schedule.');
}
