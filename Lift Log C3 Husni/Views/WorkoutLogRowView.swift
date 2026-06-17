//
//  WorkoutLogRowView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 14/06/26.
//

import SwiftUI

struct WorkoutLogRowView: View {
    let log: WorkoutLog
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(log.routineName)
                .font(.headline)
            
            HStack(spacing: 12) {
                // tanggal
                Label(formattedDate, systemImage: "calendar")
                
                // durasi
                Label(formattedDuration, systemImage: "clock")
                
                // total sets
                Label("\(totalSets) sets", systemImage: "checkmark.circle")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
    
    private var formattedDate: String {
        log.date.formatted(date: .abbreviated, time: .omitted)
    }
    
    private var formattedDuration: String {
        let minutes = log.durationSeconds / 60
        let seconds = log.durationSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private var totalSets: Int {
        log.exercises.reduce(0) { $0 + $1.sets.count }
    }
}
