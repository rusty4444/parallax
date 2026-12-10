import Cocoa
import FlutterMacOS

/// Transparent, non-intercepting drop target for the macOS window.
///
/// AppKit asks every registered view about a drag directly, so `hitTest`
/// returning nil still receives drops while pointer events (clicks, scrolling,
/// text selection) pass through to Flutter underneath.
final class ParallaxDropTarget: NSView {
  override init(frame: NSRect) {
    super.init(frame: frame)
    wantsLayer = true
    layer?.backgroundColor = NSColor.clear.cgColor
    registerForDraggedTypes([.fileURL])
  }

  required init?(coder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
  }

  override func hitTest(_ point: NSPoint) -> NSView? {
    nil
  }

  override func acceptsFirstMouse(for event: NSEvent?) -> Bool {
    false
  }

  override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
    .copy
  }

  override func prepareForDragOperation(_ sender: NSDraggingInfo) -> Bool {
    true
  }

  override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
    let urls = Self.droppedURLs(from: sender.draggingPasteboard)
    guard !urls.isEmpty else { return false }
    // Copy into the app's share cache and queue a drop intent; the Dart host
    // stages it in the composer (or opens the share sheet if no chat is open).
    ParallaxIntentStore.shared.enqueueDrop(urls)
    return true
  }

  private static func droppedURLs(from pasteboard: NSPasteboard) -> [URL] {
    var urls: [URL] = []
    for item in pasteboard.pasteboardItems ?? [] {
      guard let value = item.string(forType: .fileURL) else { continue }
      let url = URL(fileURLWithPath: value)
      var isDirectory: ObjCBool = false
      guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDirectory),
            !isDirectory.boolValue
      else { continue }
      urls.append(url)
    }
    return urls
  }
}

/// Flutter view with the window-wide drop target attached.
final class ParallaxFlutterViewController: FlutterViewController {
  override func viewDidLoad() {
    super.viewDidLoad()
    let drop = ParallaxDropTarget(frame: view.bounds)
    drop.autoresizingMask = [.width, .height]
    view.addSubview(drop)
  }
}

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = ParallaxFlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)
    // Below this the compact (phone) layout is cramped; the adaptive shell
    // switches to master-detail above 600 pt shortest side.
    self.contentMinSize = NSSize(width: 480, height: 420)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }

  /// The close button, Cmd-W and window_manager's close() hide the window
  /// instead of closing it: the Flutter engine and its Matrix sync keep
  /// running, so notifications still arrive, and the Dock icon or a
  /// notification brings the same window back. Quitting is Cmd-Q.
  override func close() {
    if styleMask.contains(.fullScreen) {
      // Ordering out a full-screen window would leave its empty Space
      // behind; hide the app instead (the Dock icon brings it back).
      NSApp.hide(nil)
    } else {
      orderOut(nil)
    }
  }
}
