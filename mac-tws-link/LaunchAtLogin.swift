import Foundation
import Combine
import ServiceManagement

class LaunchAtLogin: NSObject, ObservableObject {
    static let shared = LaunchAtLogin()
    
    @Published var isEnabled: Bool = false
    
    private var cancellables = Set<AnyCancellable>()
    
    override init() {
        super.init()
        // 暂时禁用自启动功能,因为 SMAppService 需要特定配置
        self.isEnabled = false
        
        // 监听变化并同步到系统设置
        $isEnabled
            .dropFirst()
            .sink { [weak self] enabled in
                self?.toggle(enabled)
            }
            .store(in: &cancellables)
    }
    
    private func toggle(_ enabled: Bool) {
        // 自启动功能需要额外的 Info.plist 配置和 Helper 应用
        // 暂时保留接口,后续可以实现
        print("Launch at login toggle: \(enabled)")
        print("Note: 完整的自启动功能需要配置 Login Item Helper")
    }
}
