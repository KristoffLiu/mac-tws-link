import Cocoa
import SwiftUI

class PopupWindowManager: NSObject {
    static let shared = PopupWindowManager()
    
    private var window: NSWindow?
    private var dismissTimer: Timer?
    
    func show(deviceName: String, batteryLevel: Int) {
        // 如果窗口已存在，先关闭
        close()
        
        let contentView = BatteryPopupView(deviceName: deviceName, batteryLevel: batteryLevel)
        let hostingController = NSHostingController(rootView: contentView)
        
        // 创建无边框窗口
        let newWindow = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 300, height: 100),
            styleMask: [.borderless, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        
        newWindow.isReleasedWhenClosed = false
        newWindow.backgroundColor = .clear
        newWindow.level = .floating
        newWindow.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        newWindow.isMovableByWindowBackground = true
        newWindow.hasShadow = true
        
        newWindow.contentViewController = hostingController
        
        // 居中于屏幕顶部
        if let screen = NSScreen.main {
            let screenRect = screen.visibleFrame
            let windowRect = newWindow.frame
            
            let x = screenRect.origin.x + (screenRect.width - windowRect.width) / 2
            let y = screenRect.origin.y + screenRect.height - windowRect.height - 40 // 距离顶部 40 像素
            
            newWindow.setFrameOrigin(NSPoint(x: x, y: y))
        }
        
        // 淡入动画
        newWindow.alphaValue = 0
        newWindow.makeKeyAndOrderFront(nil)
        
        NSAnimationContext.runAnimationGroup { context in
            context.duration = 0.5
            newWindow.animator().alphaValue = 1.0
        }
        
        self.window = newWindow
        
        // 3秒后自动消失
        dismissTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: false) { [weak self] _ in
            self?.close()
        }
    }
    
    func close() {
        dismissTimer?.invalidate()
        dismissTimer = nil
        
        guard let window = window else { return }
        
        NSAnimationContext.runAnimationGroup({ context in
            context.duration = 0.5
            window.animator().alphaValue = 0
        }, completionHandler: {
            window.close()
            self.window = nil
        })
    }
}
