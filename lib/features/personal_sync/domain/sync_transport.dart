import '../../../workouts/workout_store.dart';

typedef SyncPage = ({
  String? cursor,
  List<PersonalChange> changes,
  bool hasMore,
});
typedef SyncAcknowledgement = ({String code, int? revision});

abstract interface class PersonalSyncTransport {
  Future<SyncAcknowledgement> push(
    PersonalScope scope,
    PersonalCommand command,
  );
  Future<SyncPage> pull(PersonalScope scope, String? cursor);
}
