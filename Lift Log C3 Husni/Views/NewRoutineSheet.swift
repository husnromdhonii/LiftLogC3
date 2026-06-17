//
//  NewRoutineSheet.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 13/06/26.
//

import SwiftUI

//blueprint input routine (sheet)
struct NewRoutineSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var routines: [Routine]
    
    @State private var title: String = ""
    @State private var draftExercises: [DraftExercise] = [DraftExercise()]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Routine Title") {
                    TextField("e.g. Push Day", text: $title)
                }
                
                Section("Exercises") {
                    ForEach($draftExercises) { $exercise in
                        HStack {
                            TextField("Exercise name", text: $exercise.name)
                            Stepper("\(exercise.sets) sets", value: $exercise.sets, in: 1...10)
                        }
                    }
                    .onDelete { indexSet in
                        draftExercises.remove(atOffsets: indexSet)
                    }
                    
                    Button {
                        draftExercises.append(DraftExercise())
                    } label: {
                        Label("Add Exercise", systemImage: "plus.circle.fill")
                    }
                    .foregroundStyle(.green)
                }
            }
            .navigationTitle("New Routine")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveRoutine()
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
    
    private func saveRoutine() {
        let finalExercises = draftExercises
            .filter { !$0.name.isEmpty }
            .map { Exercise(name: $0.name, sets: $0.sets) }
        
        let newRoutine = Routine(
            name: title,
            lastDone: "Never done",
            exercises: finalExercises
        )
        
        routines.append(newRoutine)
    }
}
