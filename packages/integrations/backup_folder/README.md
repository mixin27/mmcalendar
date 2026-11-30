# backup_folder

A folder the person picks once, kept across launches, and the files in it. The app writes automatic backups there (Settings › Backup › Back up automatically), from the app and from the Workmanager background task.

- Android: `ACTION_OPEN_DOCUMENT_TREE` with a persistable permission; files through `DocumentsContract`. Picking needs an Activity; the rest works in the background.
- iOS: the Files folder picker and a security-scoped bookmark; files through `NSFileCoordinator`.
