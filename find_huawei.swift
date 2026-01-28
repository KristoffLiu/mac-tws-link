import Foundation

func findHuaweiBuds() {
    // 华为 FreeBuds Pro 5 的蓝牙地址: C0:DA:5E:4C:04:E3
    // 在 ioreg 中通常以 <c0da5e4c04e3> 这种 Data 形式存在
    let targetAddr = "c0da5e4c04e3"
    
    let matchingDict = IOServiceMatching("IOService")
    var iterator: io_iterator_t = 0
    let result = IOServiceGetMatchingServices(kIOMainPortDefault, matchingDict, &iterator)
    
    if result == KERN_SUCCESS {
        var service = IOIteratorNext(iterator)
        while service != 0 {
            var properties: Unmanaged<CFMutableDictionary>?
            if IORegistryEntryCreateCFProperties(service, &properties, kCFAllocatorDefault, 0) == KERN_SUCCESS,
               let dict = properties?.takeRetainedValue() as? [String: Any] {
                
                let name = dict["BTTTYName"] as? String ?? ""
                
                if found || name.contains("HUAWEIFreeBudsPro5") {
                    print("--- Dumping ALL properties for: \(name) ---")
                    for (key, value) in dict {
                        print("  \(key): \(value)")
                    }
                }
            }
            IOObjectRelease(service)
            service = IOIteratorNext(iterator)
        }
        IOObjectRelease(iterator)
    }
}

findHuaweiBuds()
