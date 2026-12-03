import AppKit

final class MascotView: NSImageView {
    private var clickTimer: Timer?
    override func mouseDown(with event: NSEvent) { /* The panel ignores mouse input. */ }
    func bounce() {
        guard let layer = self.layer else { return }
        clickTimer?.invalidate()
        let animation = CAKeyframeAnimation(keyPath: "transform.scale")
        animation.values = [1.0, 1.16, 0.94, 1.04, 1.0]
        animation.keyTimes = [0, 0.25, 0.55, 0.78, 1]
        animation.duration = 0.28
        layer.add(animation, forKey: "frogBounce")
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var panel: NSPanel!
    private var mascot: MascotView!
    private var trackingTimer: Timer?
    private var clickMonitor: Any?
    private let mascotSize: CGFloat = 42
    private let offset = NSPoint(x: 13, y: -11)

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        let frame = NSRect(x: 0, y: 0, width: mascotSize, height: mascotSize)
        panel = NSPanel(contentRect: frame, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = false
        panel.ignoresMouseEvents = true
        panel.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.cursorWindow)) + 1)
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        panel.hidesOnDeactivate = false

        mascot = MascotView(frame: frame)
        mascot.image = NSImage(contentsOf: Bundle.main.url(forResource: "milk-frog", withExtension: "png")!)
        mascot.imageScaling = .scaleProportionallyUpOrDown
        mascot.wantsLayer = true
        mascot.layer?.backgroundColor = NSColor.clear.cgColor
        panel.contentView = mascot
        panel.orderFrontRegardless()
        updatePosition()

        trackingTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 60.0, repeats: true) { [weak self] _ in
            self?.updatePosition()
        }
        if let trackingTimer { RunLoop.main.add(trackingTimer, forMode: .common) }
        clickMonitor = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in
            self?.mascot.bounce()
        }
        buildMenu()
    }

    private func updatePosition() {
        let mouse = NSEvent.mouseLocation
        panel.setFrameOrigin(NSPoint(x: mouse.x + offset.x, y: mouse.y + offset.y - mascotSize))
    }

    private func buildMenu() {
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "奶蛙鼠标已启动", action: nil, keyEquivalent: ""))
        menu.addItem(.separator())
        let quitItem = NSMenuItem(title: "退出奶蛙鼠标", action: #selector(quit), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)
        let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        item.button?.title = "🐸"
        item.menu = menu
        statusItem = item
    }
    private var statusItem: NSStatusItem?

    @objc private func quit() { NSApp.terminate(nil) }
    func applicationWillTerminate(_ notification: Notification) {
        trackingTimer?.invalidate()
        if let clickMonitor { NSEvent.removeMonitor(clickMonitor) }
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()
