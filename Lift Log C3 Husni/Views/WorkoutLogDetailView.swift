//
//  WorkoutLogDetailView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 14/06/26.
//


import SwiftUI
import SwiftData

struct WorkoutLogDetailView: View {
    let log: WorkoutLog
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var showingDeleteAlert = false
    
    var body: some View {
        List {
            // summary section
            Section("Summary") {
                LabeledContent("Date", value: log.date.formatted(date: .long, time: .omitted))
                LabeledContent("Duration", value: formattedDuration)
                LabeledContent("Total Sets", value: "\(totalSets) sets")
                LabeledContent("Total Volume", value: "\(String(format: "%.1f", totalVolume)) kg")
            }
            
            // per exercise section
            ForEach(log.exercises) { exercise in
                Section(exercise.name) {
                    HStack {
                        Text("Set")
                            .frame(width: 30, alignment: .center)
                        Spacer()
                        Text("KG")
                            .frame(width: 60, alignment: .center)
                        Spacer()
                        Text("Reps")
                            .frame(width: 60, alignment: .center)
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    
                    ForEach(Array(exercise.sets.enumerated()), id: \.element.id) { index, set in
                        HStack {
                            Text("\(index + 1)")
                                .frame(width: 30, alignment: .center)
                            Spacer()
                            Text(String(format: "%.1f", set.weight))
                                .frame(width: 60, alignment: .center)
                            Spacer()
                            Text("\(set.reps)")
                                .frame(width: 60, alignment: .center)
                        }
                    }
                }
            }
            
            // delete section
            Section {
                Button(role: .destructive) {
                    showingDeleteAlert = true
                } label: {
                    Label("Delete Workout Log", systemImage: "trash")
                }
            }
        }
        .navigationTitle(log.routineName)
        .navigationBarTitleDisplayMode(.inline)
        .alert("Delete Workout Log?", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                modelContext.delete(log)
                dismiss()
            }
        } message: {
            Text("This workout log will be permanently deleted.")
        }
    }
    
    private var formattedDuration: String {
        let minutes = log.durationSeconds / 60
        let seconds = log.durationSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private var totalSets: Int {
        log.exercises.reduce(0) { $0 + $1.sets.count }
    }
    
    private var totalVolume: Double {
        log.exercises.reduce(0) { exerciseTotal, exercise in
            exerciseTotal + exercise.sets.reduce(0) { $0 + ($1.weight * Double($1.reps)) }
        }
    }
}
