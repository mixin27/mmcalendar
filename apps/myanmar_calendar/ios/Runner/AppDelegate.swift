import Flutter
import UIKit
import UniformTypeIdentifiers
import flutter_local_notifications
import workmanager_apple

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let appIconChannelName = "dev.mixin27.mmcalendar/app_icon"
  private let widgetPeriodicTaskIdentifier = "dev.mixin27.mmcalendar.periodic_task"
  private var appIconChannel: FlutterMethodChannel?
  private var watchChannel: FlutterMethodChannel?
  private var backupFolder: BackupFolderChannel?
  @available(iOS 10.3, *)
  private var isSettingAppIcon = false

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    WorkmanagerPlugin.setPluginRegistrantCallback { registry in
      GeneratedPluginRegistrant.register(with: registry)
    }
    WorkmanagerPlugin.registerPeriodicTask(
      withIdentifier: widgetPeriodicTaskIdentifier,
      earliestBeginInSeconds: NSNumber(value: 24 * 60 * 60)
    )
    WorkmanagerPlugin.registerLaunchHandlers()
    // Started here, not with the Flutter engine, so a watch asking for data
    // can wake the app in the background.
    WatchSync.shared.start()
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    // This is required to make any communication available in the action isolate.
    FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { (registry) in
        GeneratedPluginRegistrant.register(with: registry)
    }
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    configureAppIconChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )
    configureWatchChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )
    backupFolder = BackupFolderChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )
  }

  /// Flutter calls `sync` after saving the widgets' payload.
  private func configureWatchChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "dev.mixin27.mmcalendar/watch",
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "sync":
        WatchSync.shared.send()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    watchChannel = channel
  }

  /// Called when user taps "Configure in App" button in notification's context menu
  /// This delegate method is only called if the app has requested and been granted
  /// providesAppNotificationSettings permission.
  /// @see https://developer.apple.com/documentation/usernotifications/unnotificationsettings/providesappnotificationsettings
  @available(iOS 12.0, *)
  override func userNotificationCenter(
      _ center: UNUserNotificationCenter,
      openSettingsFor notification: UNNotification?
  ) {
      let controller = window?.rootViewController as! FlutterViewController
      let channel = FlutterMethodChannel(
          name: "dev.mixin27.mmcalendar/settings",
          binaryMessenger: controller.binaryMessenger)

      channel.invokeMethod("showNotificationSettings", arguments: nil)
  }

  private func configureAppIconChannel(
    messenger: FlutterBinaryMessenger
  ) {
    let channel = FlutterMethodChannel(
      name: appIconChannelName,
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(FlutterError(
          code: "channel_unavailable",
          message: "The app icon channel is no longer available.",
          details: nil
        ))
        return
      }

      switch call.method {
      case "isSupported":
        if #available(iOS 10.3, *) {
          result(UIApplication.shared.supportsAlternateIcons)
        } else {
          result(false)
        }

      case "getCurrentIcon":
        if #available(iOS 10.3, *) {
          result(self.currentIconId())
        } else {
          result("default")
        }

      case "setAppIcon":
        guard #available(iOS 10.3, *) else {
          result(FlutterError(
            code: "unsupported",
            message: "Alternate app icons require iOS 10.3 or later.",
            details: nil
          ))
          return
        }
        guard
          let arguments = call.arguments as? [String: Any],
          let iconId = arguments["iconId"] as? String
        else {
          result(FlutterError(
            code: "invalid_argument",
            message: "A valid iconId is required.",
            details: nil
          ))
          return
        }
        self.setAppIcon(iconId: iconId, result: result)

      default:
        result(FlutterMethodNotImplemented)
      }
    }
    appIconChannel = channel
  }

  @available(iOS 10.3, *)
  private func setAppIcon(iconId: String, result: @escaping FlutterResult) {
    guard UIApplication.shared.supportsAlternateIcons else {
      result(FlutterError(
        code: "unsupported",
        message: "This device does not support alternate app icons.",
        details: nil
      ))
      return
    }

    let alternateIconName: String?
    switch iconId {
    case "default":
      alternateIconName = nil
    case "moon":
      alternateIconName = "AppIconMoon"
    case "forest":
      alternateIconName = "AppIconForest"
    case "minimal_flat":
      alternateIconName = "AppIconMinimalFlat"
    case "premium_dark":
      alternateIconName = "AppIconPremiumDark"
    case "traditional_myanmar":
      alternateIconName = "AppIconTraditionalMyanmar"
    case "dawn":
      alternateIconName = "AppIconDawn"
    case "thingyan":
      alternateIconName = "AppIconThingyan"
    case "pagoda":
      alternateIconName = "AppIconPagoda"
    case "classic":
      alternateIconName = "AppIconClassic"
    default:
      result(FlutterError(
        code: "invalid_icon",
        message: "The requested app icon is not configured.",
        details: iconId
      ))
      return
    }

    if UIApplication.shared.alternateIconName == alternateIconName {
      result(true)
      return
    }

    if isSettingAppIcon {
      result(FlutterError(
        code: "change_in_progress",
        message: "Another app icon change is already in progress.",
        details: nil
      ))
      return
    }

    DispatchQueue.main.async {
      guard UIApplication.shared.applicationState == .active else {
        result(FlutterError(
          code: "app_inactive",
          message: "Keep the app in the foreground while changing its icon.",
          details: nil
        ))
        return
      }

      self.isSettingAppIcon = true
      UIApplication.shared.setAlternateIconName(alternateIconName) { [weak self] error in
        // UIKit doesn't guarantee which queue invokes this completion handler.
        DispatchQueue.main.async {
          guard let self = self else {
            result(FlutterError(
              code: "channel_unavailable",
              message: "The app icon channel is no longer available.",
              details: nil
            ))
            return
          }

          self.isSettingAppIcon = false
          if let nsError = error as NSError? {
            NSLog(
              "Failed to switch app icon [domain=%@ code=%ld]: %@ userInfo=%@",
              nsError.domain,
              nsError.code,
              nsError.localizedDescription,
              nsError.userInfo.description
            )
            result(FlutterError(
              code: "native_change_failed",
              message: nsError.localizedDescription,
              details: ["domain": nsError.domain, "code": nsError.code]
            ))
            return
          }

          guard UIApplication.shared.alternateIconName == alternateIconName else {
            result(FlutterError(
              code: "change_not_applied",
              message: "iOS did not apply the selected app icon.",
              details: nil
            ))
            return
          }
          result(true)
        }
      }
    }
  }

  @available(iOS 10.3, *)
  private func currentIconId() -> String {
    switch UIApplication.shared.alternateIconName {
    case "AppIconMoon":
      return "moon"
    case "AppIconForest":
      return "forest"
    case "AppIconMinimalFlat":
      return "minimal_flat"
    case "AppIconPremiumDark":
      return "premium_dark"
    case "AppIconTraditionalMyanmar":
      return "traditional_myanmar"
    case "AppIconDawn":
      return "dawn"
    case "AppIconThingyan":
      return "thingyan"
    case "AppIconPagoda":
      return "pagoda"
    case "AppIconClassic":
      return "classic"
    default:
      return "default"
    }
  }
}

/// Settings › Backup › Back up automatically: a folder the person picks once
/// in Files (iCloud Drive, On My iPhone or another provider), kept as a
/// security-scoped bookmark, and the backup files in it.
///
/// A folder's id is its bookmark, base64. Files are found by name.
final class BackupFolderChannel: NSObject, UIDocumentPickerDelegate {
  private let channel: FlutterMethodChannel
  private var pending: FlutterResult?
  private let queue = DispatchQueue(label: "dev.mixin27.mmcalendar.backup_folder")

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "dev.mixin27.mmcalendar/backup_folder",
      binaryMessenger: messenger
    )
    super.init()
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result)
    }
  }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    let args = call.arguments as? [String: Any] ?? [:]
    switch call.method {
    case "pickFolder":
      pickFolder(result)
    case "folderName":
      background(result) { [self] in
        guard let url = try? self.resolve(args["id"] as? String) else { return nil }
        return Self.displayName(url)
      }
    case "list":
      background(result) { [self] in
        try self.withFolder(args["id"] as? String) { folder in
          let keys: [URLResourceKey] = [.contentModificationDateKey, .fileSizeKey]
          let files = try FileManager.default.contentsOfDirectory(
            at: folder, includingPropertiesForKeys: keys, options: [.skipsHiddenFiles])
          return files.map { file -> [String: Any] in
            let values = try? file.resourceValues(forKeys: Set(keys))
            return [
              "name": file.lastPathComponent,
              "modified": Int((values?.contentModificationDate ?? Date()).timeIntervalSince1970 * 1000),
              "size": values?.fileSize ?? 0,
            ]
          }
        }
      }
    case "write":
      background(result) { [self] in
        let data = (args["bytes"] as? FlutterStandardTypedData)?.data ?? Data()
        try self.withFolder(args["id"] as? String) { folder in
          try self.coordinate(writing: folder.appendingPathComponent(args["name"] as! String)) {
            try data.write(to: $0, options: .atomic)
          }
        }
        return nil
      }
    case "read":
      background(result) { [self] in
        try self.withFolder(args["id"] as? String) { folder -> FlutterStandardTypedData in
          var data = Data()
          var error: NSError?
          NSFileCoordinator().coordinate(
            readingItemAt: folder.appendingPathComponent(args["name"] as! String),
            options: [], error: &error
          ) { url in data = (try? Data(contentsOf: url)) ?? Data() }
          if let error { throw error }
          return FlutterStandardTypedData(bytes: data)
        }
      }
    case "delete":
      background(result) { [self] in
        try self.withFolder(args["id"] as? String) { folder in
          try self.coordinate(deleting: folder.appendingPathComponent(args["name"] as! String)) {
            try FileManager.default.removeItem(at: $0)
          }
        }
        return nil
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func background(_ result: @escaping FlutterResult, _ work: @escaping () throws -> Any?) {
    queue.async {
      do {
        let value = try work()
        DispatchQueue.main.async { result(value) }
      } catch {
        DispatchQueue.main.async {
          result(FlutterError(code: "no_access", message: error.localizedDescription, details: nil))
        }
      }
    }
  }

  private func resolve(_ id: String?) throws -> URL {
    guard let id, let bookmark = Data(base64Encoded: id) else {
      throw NSError(domain: "BackupFolder", code: 1)
    }
    var stale = false
    return try URL(resolvingBookmarkData: bookmark, options: [], relativeTo: nil, bookmarkDataIsStale: &stale)
  }

  private func withFolder<T>(_ id: String?, _ body: (URL) throws -> T) throws -> T {
    let folder = try resolve(id)
    guard folder.startAccessingSecurityScopedResource() else {
      throw NSError(domain: "BackupFolder", code: 2)
    }
    defer { folder.stopAccessingSecurityScopedResource() }
    return try body(folder)
  }

  private func coordinate(writing url: URL, _ body: (URL) throws -> Void) throws {
    var error: NSError?
    var thrown: Error?
    NSFileCoordinator().coordinate(writingItemAt: url, options: .forReplacing, error: &error) { url in
      do { try body(url) } catch { thrown = error }
    }
    if let error { throw error }
    if let thrown { throw thrown }
  }

  private func coordinate(deleting url: URL, _ body: (URL) throws -> Void) throws {
    var error: NSError?
    var thrown: Error?
    NSFileCoordinator().coordinate(writingItemAt: url, options: .forDeleting, error: &error) { url in
      do { try body(url) } catch { thrown = error }
    }
    if let error { throw error }
    if let thrown { throw thrown }
  }

  private func pickFolder(_ result: @escaping FlutterResult) {
    guard pending == nil else {
      result(FlutterError(code: "busy", message: "A folder picker is already open.", details: nil))
      return
    }
    guard let presenter = topViewController() else {
      result(FlutterError(code: "no_window", message: nil, details: nil))
      return
    }
    pending = result
    let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.folder])
    picker.delegate = self
    picker.allowsMultipleSelection = false
    presenter.present(picker, animated: true)
  }

  private func topViewController() -> UIViewController? {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
    var top = windows.first(where: { $0.isKeyWindow })?.rootViewController
      ?? windows.first?.rootViewController
    while let presented = top?.presentedViewController { top = presented }
    return top
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    guard let result = pending else { return }
    pending = nil
    guard let folder = urls.first else { result(nil); return }
    let accessing = folder.startAccessingSecurityScopedResource()
    defer { if accessing { folder.stopAccessingSecurityScopedResource() } }
    do {
      let bookmark = try folder.bookmarkData(options: [], includingResourceValuesForKeys: nil, relativeTo: nil)
      result(["id": bookmark.base64EncodedString(), "name": Self.displayName(folder)])
    } catch {
      result(FlutterError(code: "no_access", message: error.localizedDescription, details: nil))
    }
  }

  /// The name Files shows ("On My iPhone", not "File Provider Storage").
  private static func displayName(_ url: URL) -> String {
    (try? url.resourceValues(forKeys: [.localizedNameKey]))?.localizedName
      ?? url.lastPathComponent
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    pending?(nil)
    pending = nil
  }
}
