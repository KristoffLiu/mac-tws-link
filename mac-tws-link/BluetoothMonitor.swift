import Foundation
import IOBluetooth

class BluetoothMonitor: NSObject {
    static let shared = BluetoothMonitor()
    
    private var notification: IOBluetoothUserNotification?
    
    // 回调，当设备连接时触发
    var onDeviceConnected: ((IOBluetoothDevice) -> Void)?
    
    override init() {
        super.init()
    }
    
    func start() {
        print("Starting Bluetooth Monitor...")
        
        // 注册连接通知
        notification = IOBluetoothDevice.register(forConnectNotifications: self, selector: #selector(deviceConnected(_:device:)))
        
        // 检查当前已连接的设备（处理启动时已连接的情况）
        if let pairedDevices = IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice] {
            for device in pairedDevices {
                if device.isConnected() {
                    handleDevice(device)
                }
            }
        }
    }
    
    @objc private func deviceConnected(_ notification: IOBluetoothUserNotification, device: IOBluetoothDevice) {
        print("Device connected: \(device.name ?? "Unknown Device")")
        handleDevice(device)
    }
    
    private func handleDevice(_ device: IOBluetoothDevice) {
        // 过滤逻辑：只处理音频类设备
        // 0x01: Service Class (Audio), 0x05: Major Device Class (Peripheral/Audio)
        let deviceClass = device.deviceClassMajor
        let serviceClass = device.serviceClassMajor
        
        print("Device Major Class: \(deviceClass), Service Class: \(serviceClass)")
        
        // 通常 TWS 耳机会被识别为 Audio/Video 设备 (Major Class 0x04)
        // 4 是 kBluetoothDeviceClassMajorAudioVideo 的原始值
        if deviceClass == 4 {
            onDeviceConnected?(device)
        }
    }
    
    deinit {
        notification?.unregister()
    }
}
