import SwiftUI
import IOBluetooth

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
    private var statusItem: NSStatusItem?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // 配置菜单栏图标
        setupMenuBar()
        
        // 启动蓝牙监听
        BluetoothMonitor.shared.onDeviceConnected = { device in
            DispatchQueue.main.async {
                self.showTestPopup(name: device.name ?? "TWS 耳机")
            }
        }
        
        BluetoothMonitor.shared.start()
        print("macOS-TWS-Link is ready.")
    }
    
    private func setupMenuBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem?.button {
            button.image = NSImage(systemSymbolName: "headphones", accessibilityDescription: "耳机")
        }
        
        let menu = NSMenu()
        
        let launchItem = NSMenuItem(title: "开机自启动", action: #selector(toggleLaunchAtLogin), keyEquivalent: "")
        launchItem.state = LaunchAtLogin.shared.isEnabled ? .on : .off
        menu.addItem(launchItem)
        
        menu.addItem(NSMenuItem(title: "测试弹窗", action: #selector(triggerTest), keyEquivalent: "t"))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "退出", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        
        statusItem?.menu = menu
    }
    
    @objc private func toggleLaunchAtLogin(_ sender: NSMenuItem) {
        LaunchAtLogin.shared.isEnabled.toggle()
        sender.state = LaunchAtLogin.shared.isEnabled ? .on : .off
    }
    
    @objc private func triggerTest() {
        showTestPopup(name: "测试耳机")
    }
    
    private func showTestPopup(name: String) {
        // 尝试从 IOKit 读取真实电量
        var info = BatteryReader.shared.getBatteryInfo(for: name)
        
        // 如果没有读到任何电量，则使用模拟数据
        if info.main == nil && !info.hasMultiple {
            if name == "测试耳机" {
                // 模拟一个典型的 TWS 耳机 (L/R/Case)
                info = BatteryInfo(
                    deviceName: "AirPods Pro (Testing)",
                    main: nil,
                    left: 75,
                    right: 82,
                    caseBattery: 100,
                    isMainCharging: false,
                    isLeftCharging: true,
                    isRightCharging: false,
                    isCaseCharging: true
                )
            } else {
                // 背景模拟
                info = BatteryInfo(
                    deviceName: name,
                    main: Int.random(in: 40...100),
                    left: nil,
                    right: nil,
                    caseBattery: nil,
                    isMainCharging: false,
                    isLeftCharging: false,
                    isRightCharging: false,
                    isCaseCharging: false
                )
            }
        }
        
        PopupWindowManager.shared.show(info: info)
    }
}
