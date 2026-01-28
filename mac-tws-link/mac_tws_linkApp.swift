import SwiftUI

@main
struct mac_tws_linkApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            // 设置窗口（如果需要）
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        // 配置菜单栏图标（可选，目前主要是初始化核心逻辑）
        setupMenuBar()
        
        // 启动蓝牙监听
        BluetoothMonitor.shared.onDeviceConnected = { device in
            DispatchQueue.main.async {
                // 模拟电量（后续阶段会接入 IOKit 获取真实电量）
                let randomBattery = Int.random(in: 40...100)
                PopupWindowManager.shared.show(
                    deviceName: device.name ?? "TWS 耳机",
                    batteryLevel: randomBattery
                )
            }
        }
        
        BluetoothMonitor.shared.start()
        print("macOS-TWS-Link is ready.")
    }
    
    private func setupMenuBar() {
        // 后续可以在这里创建 NSStatusItem
    }
}
