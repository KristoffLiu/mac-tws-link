import SwiftUI

struct BatteryPopupView: View {
    let info: BatteryInfo
    
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 12) {
            Text(info.deviceName)
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
                .padding(.top, 8)
            
            HStack(spacing: 24) {
                if let left = info.left {
                    BatteryItem(label: "L", level: left, icon: "headphones", isCharging: info.isLeftCharging)
                }
                
                if let right = info.right {
                    BatteryItem(label: "R", level: right, icon: "headphones", isCharging: info.isRightCharging)
                }
                
                if let caseB = info.caseBattery {
                    BatteryItem(label: "Case", level: caseB, icon: "briefcase", isCharging: info.isCaseCharging)
                }
                
                if !info.hasMultiple, let main = info.main {
                    BatteryItem(label: "电量", level: main, icon: "headphones", isCharging: info.isMainCharging)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 16)
        }
        .frame(minWidth: 260)
        .background(.ultraThinMaterial)
        .cornerRadius(24)
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.white.opacity(0.15), lineWidth: 0.5)
        )
        .shadow(color: Color.black.opacity(0.25), radius: 15, x: 0, y: 8)
        .offset(y: isAnimating ? 0 : -20)
        .opacity(isAnimating ? 1.0 : 0.0)
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0)) {
                isAnimating = true
            }
        }
    }
}

struct BatteryItem: View {
    let label: String
    let level: Int
    let icon: String
    let isCharging: Bool
    
    var body: some View {
        VStack(spacing: 6) {
            ZStack(alignment: .bottomTrailing) {
                ZStack {
                    Circle()
                        .fill(Color.accentColor.opacity(0.1))
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: icon)
                        .font(.system(size: 18))
                        .foregroundColor(.accentColor)
                }
                
                if isCharging {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.green)
                        .padding(2)
                        .background(Color.white)
                        .clipShape(Circle())
                        .offset(x: 4, y: 4)
                        .shadow(radius: 1)
                }
            }
            
            Text(label)
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.secondary)
            
            Text("\(level)%")
                .font(.system(size: 13, weight: .medium, design: .monospaced))
        }
    }
}
