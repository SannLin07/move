import 'package:timezone/data/latest.dart' as data;
import 'package:timezone/timezone.dart' as tz;

final _calendarZones = (() {
  data.initializeTimeZones();
  return tz.timeZoneDatabase.locations;
})();

DateTime Function() personalClock(String timezone) {
  final location = _calendarZones[timezone] ?? tz.UTC;
  return () => tz.TZDateTime.now(location);
}
