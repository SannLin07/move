import 'package:flutter/foundation.dart';

const personalSyncEnabled =
    !kIsWeb && bool.fromEnvironment('MOVE_PERSONAL_SYNC');
