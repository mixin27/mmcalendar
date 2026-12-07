import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  /// The phone layout needs about this much; below it the calendar grid
  /// gets cramped.
  static let minimumSize = NSSize(width: 400, height: 700)
  static let defaultSize = NSSize(width: 1200, height: 800)
  static let autosaveName = "MainWindow"

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController
    self.title = "Myanmar Calendar"
    self.contentMinSize = Self.minimumSize
    // First launch opens at the default size, centred; after that the
    // window comes back at the size and place the person left it.
    if !self.setFrameUsingName(Self.autosaveName) {
      let content = NSRect(origin: .zero, size: Self.defaultSize)
      self.setFrame(self.frameRect(forContentRect: content), display: true)
      self.center()
    }
    self.setFrameAutosaveName(Self.autosaveName)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
