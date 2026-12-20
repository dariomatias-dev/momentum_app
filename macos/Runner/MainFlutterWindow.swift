import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController
    // Opens wide enough for the two panes and never narrower than a phone.
    self.setContentSize(NSSize(width: 1100, height: 760))
    self.contentMinSize = NSSize(width: 360, height: 600)
    self.center()

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
