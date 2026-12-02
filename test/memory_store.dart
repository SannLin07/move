import 'package:move/workouts/workout.dart';
import 'package:move/workouts/workout_store.dart';

class MemoryStore implements WorkoutStore {
  final records = <String, Map<String, Object?>>{};
  bool failNext = false;

  @override
  Future<List<Workout>> load() async =>
      records.values.map(Workout.fromJson).toList();

  @override
  Future<void> write(List<Workout> changed) async {
    if (failNext) {
      failNext = false;
      throw Exception('Simulated write failure');
    }
    records.addEntries(
      changed.map((workout) => MapEntry(workout.id, workout.toJson())),
    );
  }

  @override
  Future<void> clear() async => records.clear();
}
