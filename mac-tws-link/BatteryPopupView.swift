import SwiftUI

struct BatteryPopupView: View {
    let deviceName: String
    let batteryLevel: Int // 0-100
    
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 12) {
            // 耳机/图标区域
            HStack(spacing: 20) {
                Image(systemName: "headphones")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40, height: 40)
                    .foregroundColor(.accentColor)
                    .scaleEffect(isAnimating ? 1.1 : 1.0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0), value: isAnimating)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(deviceName)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                    
                    HStack(spacing: 6) {
                        // 电池图标
                        Image(systemName: batteryIcon)
                            .foregroundColor(batteryColor)
                        
                        Text("\(batteryLevel)%")
                            .font(.system(size: 14, weight: .medium, design: .monospaced))
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
        }
        .frame(minWidth: 240)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.1), lineWidth: 0.5)
        )
        .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
        .onAppear {
            isAnimating = true
        }
    }
    
    // 根据电量动态切换图标
    private var batteryIcon: String {
        if batteryLevel >= 90 { return "battery.100" }
        if batteryLevel >= 60 { return "battery.75" }
        if batteryLevel >= 30 { return "battery.50" }
        return "battery.25"
    }
    
    // 根据电量动态切换颜色
    private var batteryColor: Color {
        if batteryLevel <= 20 { return .red }
        if batteryLevel >= 80 { return .green }
        return .primary
    }
}

// 预览
struct BatteryPopupView_Previews: PreviewProvider {
    static var previews: some View {
        BatteryPopupView(deviceName: "AirPods Pro", batteryLevel: 85)
            .padding()
            .background(Color.gray.opacity(0.2))
    }
}
