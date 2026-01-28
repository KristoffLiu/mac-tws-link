import Foundation
import IOKit

struct BatteryInfo {
    let deviceName: String
    let main: Int?
    let left: Int?
    let right: Int?
    let caseBattery: Int?
    
    // 充电状态
    let isMainCharging: Bool
    let isLeftCharging: Bool
    let isRightCharging: Bool
    let isCaseCharging: Bool
    
    var hasMultiple: Bool {
        return left != nil || right != nil || caseBattery != nil
    }
    
    // 显式初始化方法，支持默认参数
    init(deviceName: String, 
         main: Int? = nil, 
         left: Int? = nil, 
         right: Int? = nil, 
         caseBattery: Int? = nil,
         isMainCharging: Bool = false, 
         isLeftCharging: Bool = false, 
         isRightCharging: Bool = false, 
         isCaseCharging: Bool = false) {
        self.deviceName = deviceName
        self.main = main
        self.left = left
        self.right = right
        self.caseBattery = caseBattery
        self.isMainCharging = isMainCharging
        self.isLeftCharging = isLeftCharging
        self.isRightCharging = isRightCharging
        self.isCaseCharging = isCaseCharging
    }
}

class BatteryReader {
    static let shared = BatteryReader()
    
    func getBatteryInfo(for deviceName: String) -> BatteryInfo {
        var main: Int?, left: Int?, right: Int?, caseB: Int?
        var mc = false, lc = false, rc = false, cc = false
        
        let classes = ["AppleDeviceManagementHIDEventService", "AppleBluetoothHIDBattery"]
        
        for serviceClass in classes {
            let matchingDict = IOServiceMatching(serviceClass)
            var iterator: io_iterator_t = 0
            let result = IOServiceGetMatchingServices(kIOMainPortDefault, matchingDict, &iterator)
            
            if result == KERN_SUCCESS {
                var service = IOIteratorNext(iterator)
                while service != 0 {
                    defer {
                        IOObjectRelease(service)
                        service = IOIteratorNext(iterator)
                    }
                    
                    var properties: Unmanaged<CFMutableDictionary>?
                    if IORegistryEntryCreateCFProperties(service, &properties, kCFAllocatorDefault, 0) == KERN_SUCCESS,
                       let dict = properties?.takeRetainedValue() as? [String: Any] {
                        
                        let product = dict["Product"] as? String ?? ""
                        if product.lowercased().contains(deviceName.lowercased()) || deviceName.lowercased().contains(product.lowercased()) {
                            
                            // 电量 keys
                            if let v = dict["BatteryPercent"] as? Int { main = v }
                            if let v = dict["BatteryPercentLeft"] as? Int { left = v }
                            if let v = dict["BatteryPercentRight"] as? Int { right = v }
                            if let v = dict["BatteryPercentCase"] as? Int { caseB = v }
                            
                            // 备用 keys (部分三方设备使用)
                            if main == nil { if let v = dict["BatteryLevel"] as? Int { main = v } }
                            
                            // 充电状态 (0 = No, 1 = Yes)
                            if let v = dict["BatteryCharging"] as? Int { mc = (v == 1) }
                            if let v = dict["LeftBatteryCharging"] as? Int { lc = (v == 1) }
                            if let v = dict["RightBatteryCharging"] as? Int { rc = (v == 1) }
                            if let v = dict["CaseBatteryCharging"] as? Int { cc = (v == 1) }
                        }
                    }
                }
                IOObjectRelease(iterator)
            }
        }
        
        return BatteryInfo(
            deviceName: deviceName,
            main: main, left: left, right: right, caseBattery: caseB,
            isMainCharging: mc, isLeftCharging: lc, isRightCharging: rc, isCaseCharging: cc
        )
    }
}
