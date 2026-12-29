import AppKit

// Menu bar app: brings awdl0 up and restarts the Universal Control daemons.
let script = "/sbin/ifconfig awdl0 up; /usr/bin/killall -9 UniversalControl; /usr/bin/killall sharingd rapportd; true"

final class App: NSObject, NSApplicationDelegate {
    let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

    func applicationDidFinishLaunching(_ n: Notification) {
        item.button?.image = NSImage(systemSymbolName: "cursorarrow.rays", accessibilityDescription: "Relink")
        let menu = NSMenu()
        menu.addItem(withTitle: "Reset link", action: #selector(reset), keyEquivalent: "r").target = self
        menu.addItem(.separator())
        menu.addItem(withTitle: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        item.menu = menu
    }

    @objc func reset() {
        var err: NSDictionary?
        NSAppleScript(source: "do shell script \"\(script)\" with administrator privileges")?.executeAndReturnError(&err)
        if let err, (err[NSAppleScript.errorNumber] as? Int) != -128 { // -128 = user cancelled
            let a = NSAlert(); a.messageText = "Reset failed"; a.informativeText = "\(err[NSAppleScript.errorMessage] ?? err)"; a.runModal()
        }
    }
}

let app = NSApplication.shared
let delegate = App()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
