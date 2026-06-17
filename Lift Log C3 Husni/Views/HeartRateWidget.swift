//
//  HeartRateWidget.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 16/06/26.
//


import SwiftUI

struct HeartRateWidget: View {
    let currentBPM: Int
    
    @State private var isPulsing = false
    
    private var userAge: Int {
        let age = UserDefaults.standard.integer(forKey: "userAge")
        return age > 0 ? age : 22
    }
    
    private var maxHR: Double {
        Double(220 - userAge)
    }
    
    private var status: HRStatus {
        guard currentBPM > 0 else {
            return HRStatus(label: "Connecting", color: .gray)
        }
        let pct = Double(currentBPM) / maxHR
        if pct < 0.60 {
            return HRStatus(label: "Push Harder", color: .blue)
        } else if pct > 0.85 {
            return HRStatus(label: "Slow Down", color: .red)
        } else {
            return HRStatus(label: "Optimal", color: .green)
        }
    }
    
    var body: some View {
        HStack(spacing: 10) {
            
            // MARK: Heart + pulse
            ZStack {
                // pulse ring
                Circle()
                    .stroke(status.color.opacity(0.35), lineWidth: 1.5)
                    .frame(width: 28, height: 28)
                    .scaleEffect(isPulsing ? 1.6 : 1.0)
                    .opacity(isPulsing ? 0 : 0.8)
                    .animation(
                        .easeOut(duration: 1.2).repeatForever(autoreverses: false),
                        value: isPulsing
                    )
                
                Image(systemName: "heart.fill")
                    .foregroundStyle(status.color)
                    .font(.system(size: 14))
            }
            .onAppear { isPulsing = true }
            
            // MARK: BPM
            Text(currentBPM > 0 ? "\(currentBPM)" : "--")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
                .contentTransition(.numericText())
                .animation(.spring(duration: 0.3), value: currentBPM)
            
            Spacer()
            
            // MARK: Status dot + label
            HStack(spacing: 5) {
                Circle()
                    .fill(status.color)
                    .frame(width: 7, height: 7)
                Text(status.label)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
//        .background(.regularMaterial)
        .glassEffect()
//        .clipShape(Capsule())
        .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 2)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }
}

struct HRStatus {
    let label: String
    let color: Color
}

#Preview("Connecting") {
    ZStack(alignment: .bottom) {
        Color(.secondarySystemBackground).ignoresSafeArea()
        HeartRateWidget(currentBPM: 0)
    }
}

#Preview("Push Harder") {
    ZStack(alignment: .bottom) {
        Color(.secondarySystemBackground).ignoresSafeArea()
        HeartRateWidget(currentBPM: 90)
    }
}

#Preview("Optimal") {
    ZStack(alignment: .bottom) {
        Color(.secondarySystemBackground).ignoresSafeArea()
        HeartRateWidget(currentBPM: 142)
    }
}

#Preview("Slow Down") {
    ZStack(alignment: .bottom) {
        Color(.secondarySystemBackground).ignoresSafeArea()
        HeartRateWidget(currentBPM: 175)
    }
}
