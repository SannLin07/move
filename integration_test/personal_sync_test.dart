import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'personal_sync_fixture.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'migrates v1, isolates accounts, replays and reconciles offline writes',
    (_) => exercisePersonalSqlite(),
  );
}
