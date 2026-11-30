import Flutter
import UIKit
import UniformTypeIdentifiers

/// A folder the person picks once in Files (iCloud Drive, On My iPhone or
/// another provider), kept as a security-scoped bookmark, and the files in
/// it. Registered in every engine, including the Workmanager one: picking
/// needs a window, everything else works in the background.
///
/// A folder's id is its bookmark, base64. Files are found by name.
public final class BackupFolderPlugin: NSObject, FlutterPlugin, UIDocumentPickerDelegate {
  private var pending: FlutterResult?
  private let queue = DispatchQueue(label: "dev.mixin27.mmcalendar.backup_folder")

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "dev.mixin27.mmcalendar/backup_folder",
      binaryMessenger: registrar.messenger()
    )
    let instance = BackupFolderPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    route(call, result)
  }

  private func route(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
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

  public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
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

  public func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    pending?(nil)
    pending = nil
  }
}
