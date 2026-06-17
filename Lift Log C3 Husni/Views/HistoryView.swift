//
//  HistoryView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 14/06/26.
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    
    @Query(sort: \WorkoutLog.date, order: .reverse)
    private var workoutLogs: [WorkoutLog]
    
    var body: some View {
        NavigationStack {
            Group {
                if workoutLogs.isEmpty {
                    // empty state
                    ContentUnavailableView(
                        "No Workouts Yet",
                        systemImage: "dumbbell",
                        description: Text("Finish a workout to see your history here.")
                    )
                } else {
                    List(workoutLogs) { log in
                        NavigationLink(destination: WorkoutLogDetailView(log: log)) {
                            WorkoutLogRowView(log: log)
                        }
                    }
                }
            }
            .background(Color(.secondarySystemBackground).ignoresSafeArea())
            .navigationTitle("History")
        }
    }
}

#Preview {
    HistoryView()
}
