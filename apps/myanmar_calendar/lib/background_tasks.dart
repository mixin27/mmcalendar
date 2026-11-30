import 'package:home_widgets/home_widgets.dart' show runWidgetBackgroundTask;
import 'package:workmanager/workmanager.dart';

import 'services/auto_backup.dart';

/// The app's daily background task (Workmanager on Android, background app
/// refresh on iOS): the home-screen widgets' data, then an automatic backup
/// when one is due.
@pragma('vm:entry-point')
void appCallbackDispatcher() {
  Workmanager().executeTask((task, _) async {
    final widgets = await runWidgetBackgroundTask(task);
    await AutoBackup.runInBackground();
    return widgets;
  });
}
