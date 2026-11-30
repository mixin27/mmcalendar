import 'package:myanmar_calendar_wear/app/view/app.dart';
import 'package:myanmar_calendar_wear/app/watch_icons.dart';
import 'package:myanmar_calendar_wear/bootstrap.dart';

Future<void> main() {
  WatchIcons.shrinkFonts();
  return bootstrap(App.new);
}
