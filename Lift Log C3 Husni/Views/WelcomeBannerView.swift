//
//  WelcomeBannerView.swift
//  Lift Log C3 Husni
//

import SwiftUI
import SwiftData

struct WelcomeBannerView: View {
    
    @Query(sort: \WorkoutLog.date, order: .reverse)
    private var allLogs: [WorkoutLog]
    
    let userName: String = "Husni"
    
    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            
            // MARK: Header
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Hi, \(userName) 👋")
                        .font(.title)
                        .fontWeight(.bold)
                    Text(greetingText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(.gray)
            }
            
            // MARK: Hero — stack of capsules
            HStack(spacing: 12) {
                Spacer()
                
                // far left — paling kecil, paling belakang
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(.systemGray5))
                    .frame(width: 52, height: 72)
                
                // left — medium
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color(.systemGray4))
                    .frame(width: 68, height: 92)
                
                // CENTER — current emoji, paling besar, paling depan
                ZStack {
                    // background emoji (blur — efek depth)
                    Text(motivationEmoji)
                        .font(.system(size: 72))
                        .blur(radius: 8)
                        .opacity(0.4)
                    
                    // glass capsule
                    Capsule()
                        .fill(.clear)
                        .frame(width: 100, height: 140)
                        .glassEffect()
                    
                    // foreground emoji
                    Text(motivationEmoji)
                        .font(.system(size: 72))
                }
                .frame(width: 100, height: 140)
                .zIndex(1)
                
                // right — medium
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color(.systemGray4))
                    .frame(width: 68, height: 92)
                
                // far right — paling kecil, paling belakang
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(.systemGray5))
                    .frame(width: 52, height: 72)
                
                Spacer()
            }
            
            // MARK: Footer
            VStack(spacing: 6) {
                if let lastLog = allLogs.first {
                    Text("YOUR LAST WORKOUT WAS:")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .kerning(1.2)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Text("\(daysAgoText(for: lastLog.date)) | \(lastLog.durationSeconds / 60) mins")
                        .font(.title)
                        .fontWeight(.heavy)
                        .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    Text("NO WORKOUTS YET")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .kerning(1.2)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    Text("Start your first one! 💪")
                        .font(.title2)
                        .fontWeight(.heavy)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
        }
        .padding(24)
    }
    
    // MARK: - Helpers
    
    private var daysAgo: Int {
        guard let lastLog = allLogs.first else { return 999 }
        return Calendar.current.dateComponents(
            [.day],
            from: lastLog.date,
            to: Date()
        ).day ?? 0
    }
    
    private var motivationEmoji: String {
        switch daysAgo {
        case 0:     return "🔥"
        case 1:     return "💪"
        case 2:     return "😊"
        case 3, 4:  return "😢"
        default:    return "💀"
        }
    }
    
    private var greetingText: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:  return "Good morning!"
        case 12..<17: return "Good afternoon!"
        case 17..<21: return "Good evening!"
        default:      return "Good night!"
        }
    }
    
    private func daysAgoText(for date: Date) -> String {
        switch daysAgo {
        case 0:  return "Today"
        case 1:  return "Yesterday"
        default: return "\(daysAgo)d ago"
        }
    }
}

#Preview {
    WelcomeBannerView()
        .background(Color(.secondarySystemBackground))
}
