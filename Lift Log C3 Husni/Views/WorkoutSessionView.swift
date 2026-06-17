//
//  WorkoutSessionView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import SwiftUI
import Combine
import SwiftData

struct WorkoutSessionView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \WorkoutLog.date, order: .reverse)
    private var allLogs: [WorkoutLog]
    
    let routineName: String
    
    @State private var activeExercises: [ActiveExercise]
    @State private var elapsedSeconds = 0
    @State private var showingAddExerciseSheet = false
    @State private var showingFinishAlert = false
    @State private var showingDiscardAlert = false
    @State private var currentBPM: Int = 0
    
    init(routine: Routine) {
        self.routineName = routine.name
        self._activeExercises = State(
            initialValue: routine.exercises.map { exercise in
                ActiveExercise(
                    name: exercise.name,
                    sets: (1...exercise.sets).map { _ in WorkoutSet() }
                )
            }
        )
    }
    
    var body: some View {
        
        List {
            
            ForEach($activeExercises) { $exercise in
                
                Section {
                    
                    HStack {
                        Text("SET")
                            .frame(width: 30)
                        Spacer()
                        Text("PREVIOUS")
                            .frame(width: 80)
                        Spacer()
                        Text("KG")
                            .frame(width: 50)
                        Spacer()
                        Text("REPS")
                            .frame(width: 50)
                        Spacer()
                        Image(systemName: "checkmark")
                            .frame(width: 28)
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    
                    ForEach(Array(exercise.sets.enumerated()), id: \.element.id) { index, _ in
                        SetRowView(
                            set: $exercise.sets[index],
                            index: index
                        )
                    }
                    .onDelete { indexSet in
                        exercise.sets.remove(atOffsets: indexSet)
                    }
                    
                    Button {
                        exercise.sets.append(WorkoutSet())
                    } label: {
                        Label("Add Set", systemImage: "plus")
                    }
                    
                } header: {
                    Text(exercise.name)
                        .font(.headline)
                }
            }
            
            Section {
                Button {
                    showingAddExerciseSheet = true
                } label: {
                    Label("Add Exercise", systemImage: "plus.circle.fill")
                }
                .foregroundStyle(.green)
            }
            
            Section {
                Button(role: .destructive) {
                    showingDiscardAlert = true
                } label: {
                    Label("Discard Workout", systemImage: "trash")
                        .foregroundStyle(.red)
                }
            }
        }
        .onAppear {
            fillPreviousData()
        }
        .safeAreaPadding(.bottom, 100)
        .sheet(isPresented: $showingAddExerciseSheet) {
            AddExerciseSheet(activeExercises: $activeExercises)
        }
        .navigationTitle(routineName)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .overlay(alignment: .bottom) {
            HeartRateWidget(currentBPM: currentBPM)}
        .toolbar {
            
            
            
            ToolbarItem(placement: .principal) {
                VStack {
                    Text(routineName)
                        .font(.headline)
                    Text(formattedTime)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button("Finish") {
                    showingFinishAlert = true
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .alert("Finish Workout?", isPresented: $showingFinishAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Finish") {
                saveWorkout()
                dismiss()
            }
        } message: {
            Text("Are you sure you want to finish this workout?")
        }
        .alert("Discard Workout?", isPresented: $showingDiscardAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Discard", role: .destructive) {
                dismiss()
            }
        } message: {
            Text("This workout and all logged sets will be lost.")
        }
        .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { _ in
            elapsedSeconds += 1
        }
        .toolbar(.hidden, for: .tabBar)
    }
    

    private var formattedTime: String {
        let minutes = elapsedSeconds / 60
        let seconds = elapsedSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private func fillPreviousData() {
        // cari WorkoutLog terbaru yang routineNamenya sama
        let matchingLog = allLogs.first { $0.routineName == routineName }
        
        guard let log = matchingLog else { return }
        
        for exerciseIndex in activeExercises.indices {
            let exerciseName = activeExercises[exerciseIndex].name
            
            // cari LoggedExercise yang namanya sama
            guard let loggedExercise = log.exercises.first(where: { $0.name == exerciseName })
            else { continue }
            
            // isi previousWeight & previousReps per set
            for setIndex in activeExercises[exerciseIndex].sets.indices {
                guard setIndex < loggedExercise.sets.count else { break }
                
                let loggedSet = loggedExercise.sets[setIndex]
                activeExercises[exerciseIndex].sets[setIndex].previousWeight = loggedSet.weight
                activeExercises[exerciseIndex].sets[setIndex].previousReps = loggedSet.reps
            }
        }
    }
    
    private func saveWorkout() {
        let loggedExercises = activeExercises.compactMap { active -> LoggedExercise? in
            let completedSets = active.sets
                .filter { $0.isCompleted }
                .map { LoggedSet(weight: $0.weight, reps: $0.reps) }
            
            guard !completedSets.isEmpty else { return nil }
            
            return LoggedExercise(name: active.name, sets: completedSets)
        }
        
        guard !loggedExercises.isEmpty else { return }
        
        let log = WorkoutLog(
            routineName: routineName,
            date: Date(),
            durationSeconds: elapsedSeconds,
            exercises: loggedExercises
        )
        
        modelContext.insert(log)
    }
}

#Preview {
    WorkoutSessionView(
        routine: Routine(
            name: "Push Day",
            lastDone: "Yesterday",
            exercises: [
                Exercise(name: "Bench Press", sets: 4),
                Exercise(name: "Incline Press", sets: 3),
                Exercise(name: "Tricep Pushdown", sets: 3)
            ]
        )
    )
}
