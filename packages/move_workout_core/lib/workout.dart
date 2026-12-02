enum WorkoutStatus {
  scheduled('Scheduled'),
  inProgress('In progress'),
  completed('Completed'),
  partial('Partial'),
  skipped('Skipped'),
  missed('Missed'),
  restDay('Rest day');

  const WorkoutStatus(this.label);

  final String label;

  bool get isHistory => switch (this) {
    completed || partial || skipped || missed => true,
    scheduled || inProgress || restDay => false,
  };
}

enum ExerciseUnit {
  reps('reps'),
  seconds('sec');

  const ExerciseUnit(this.label);

  final String label;
}

final class WorkoutFailure implements Exception {
  const WorkoutFailure(this.message);
  final String message;
}

String dayKey(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';

DateTime calendarDay(DateTime day, [int offset = 0]) =>
    DateTime(day.year, day.month, day.day + offset);

Uri? youtubeUri(String raw) {
  final uri = Uri.tryParse(raw.trim());
  if (uri == null ||
      uri.scheme != 'https' ||
      uri.hasPort ||
      uri.userInfo.isNotEmpty) {
    return null;
  }
  final parts = uri.pathSegments;
  final videoId = switch (uri.host.toLowerCase()) {
    'youtu.be' when parts.length == 1 => parts.single,
    'youtube.com' || 'www.youtube.com' || 'm.youtube.com' => switch (parts) {
      ['watch'] => uri.queryParameters['v'],
      ['shorts' || 'live' || 'embed', final id] => id,
      _ => null,
    },
    _ => null,
  };
  if (videoId == null || !RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(videoId)) {
    return null;
  }
  return Uri.https('www.youtube.com', '/watch', {'v': videoId});
}

final class Exercise {
  const Exercise({
    required this.name,
    required this.sets,
    required this.target,
    this.unit = ExerciseUnit.reps,
    this.restSeconds = 30,
  });

  final String name;
  final int sets;
  final int target;
  final ExerciseUnit unit;
  final int restSeconds;

  String get prescription =>
      '$sets ${sets == 1 ? 'set' : 'sets'} × $target ${unit.label}';

  static int maxTarget(ExerciseUnit unit) =>
      unit == ExerciseUnit.reps ? 500 : 3600;

  bool get isValid =>
      name.trim().isNotEmpty &&
      name.trim().length <= 80 &&
      sets >= 1 &&
      sets <= 30 &&
      target >= 1 &&
      target <= maxTarget(unit) &&
      restSeconds >= 0 &&
      restSeconds <= 900;

  Map<String, Object?> toJson() => {
    'name': name,
    'sets': sets,
    'target': target,
    'unit': unit.name,
    'rest': restSeconds,
  };

  factory Exercise.fromJson(Map<String, Object?> json) => Exercise(
    name: json['name'] as String,
    sets: json['sets'] as int,
    target: json['target'] as int,
    unit: ExerciseUnit.values.byName(json['unit'] as String),
    restSeconds: json['rest'] as int,
  );
}

final class WorkoutDraft {
  WorkoutDraft({
    required this.title,
    required this.date,
    required List<Exercise> exercises,
    this.tutorial,
    this.isRestDay = false,
  }) : exercises = List.unmodifiable(exercises);

  final String title;
  final DateTime date;
  final List<Exercise> exercises;
  final Uri? tutorial;
  final bool isRestDay;

  void validate(DateTime today) {
    if (title.trim().isEmpty || title.trim().length > 80) {
      throw const WorkoutFailure('Enter a title up to 80 characters.');
    }
    if (calendarDay(date).isBefore(calendarDay(today))) {
      throw const WorkoutFailure('Choose today or a future date.');
    }
    if (isRestDay
        ? exercises.isNotEmpty
        : exercises.isEmpty || exercises.length > 40) {
      throw const WorkoutFailure('A workout needs 1 to 40 exercises.');
    }
    if (exercises.any((exercise) => !exercise.isValid)) {
      throw const WorkoutFailure(
        'Check the exercise names, sets, targets and rest times.',
      );
    }
    if (tutorial != null && youtubeUri(tutorial.toString()) == null) {
      throw const WorkoutFailure('Enter a valid YouTube video link.');
    }
  }
}

final class Workout {
  Workout({
    required this.id,
    required this.title,
    required this.day,
    required this.status,
    required List<Exercise> exercises,
    List<int>? loggedSets,
    this.tutorial,
    this.startedAt,
    this.endedAt,
    this.restUntil,
    this.setUntil,
  }) : exercises = List.unmodifiable(exercises),
       loggedSets = List.unmodifiable(
         loggedSets ?? List.filled(exercises.length, 0),
       );

  factory Workout.fromDraft(String id, WorkoutDraft draft) => Workout(
    id: id,
    title: draft.title.trim(),
    day: dayKey(draft.date),
    status: draft.isRestDay ? WorkoutStatus.restDay : WorkoutStatus.scheduled,
    exercises: draft.exercises,
    tutorial: draft.tutorial,
  );

  final String id;
  final String title;
  final String day;
  final WorkoutStatus status;
  final List<Exercise> exercises;
  final List<int> loggedSets;
  final Uri? tutorial;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final DateTime? restUntil;
  final DateTime? setUntil;

  DateTime get date => DateTime.parse(day);
  int get totalSets =>
      exercises.fold(0, (total, exercise) => total + exercise.sets);
  int get setsDone => loggedSets.fold(0, (total, count) => total + count);
  bool get allSetsDone => totalSets > 0 && setsDone == totalSets;
  int? get nextExercise {
    for (var index = 0; index < exercises.length; index++) {
      if (loggedSets[index] < exercises[index].sets) {
        return index;
      }
    }
    return null;
  }

  Workout withProgress({
    required WorkoutStatus status,
    List<int>? loggedSets,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? restUntil,
    DateTime? setUntil,
  }) => Workout(
    id: id,
    title: title,
    day: day,
    status: status,
    exercises: exercises,
    loggedSets: loggedSets ?? this.loggedSets,
    tutorial: tutorial,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt,
    restUntil: restUntil,
    setUntil: setUntil,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'day': day,
    'status': status.name,
    'exercises': exercises.map((exercise) => exercise.toJson()).toList(),
    'loggedSets': loggedSets,
    'tutorial': tutorial?.toString(),
    'startedAt': startedAt?.toUtc().toIso8601String(),
    'endedAt': endedAt?.toUtc().toIso8601String(),
    'restUntil': restUntil?.toUtc().toIso8601String(),
    'setUntil': setUntil?.toUtc().toIso8601String(),
  };

  factory Workout.fromJson(Map<String, Object?> json) => Workout(
    id: json['id'] as String,
    title: json['title'] as String,
    day: json['day'] as String,
    status: WorkoutStatus.values.byName(json['status'] as String),
    exercises: (json['exercises'] as List)
        .cast<Map<String, Object?>>()
        .map(Exercise.fromJson)
        .toList(),
    loggedSets: (json['loggedSets'] as List).cast<int>(),
    tutorial: switch (json['tutorial']) {
      final String uri => youtubeUri(uri),
      _ => null,
    },
    startedAt: _parseTime(json['startedAt']),
    endedAt: _parseTime(json['endedAt']),
    restUntil: _parseTime(json['restUntil']),
    setUntil: _parseTime(json['setUntil']),
  );

  static DateTime? _parseTime(Object? value) =>
      value is String ? DateTime.parse(value) : null;
}

const starterExercises = [
  Exercise(name: 'Bodyweight squat', sets: 2, target: 12),
  Exercise(name: 'Push-up', sets: 2, target: 8),
  Exercise(name: 'Glute bridge', sets: 2, target: 12),
  Exercise(
    name: 'Forearm plank',
    sets: 2,
    target: 30,
    unit: ExerciseUnit.seconds,
  ),
];
