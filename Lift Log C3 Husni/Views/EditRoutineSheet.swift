//
//  EditRoutineSheet.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 13/06/26.
//

import SwiftUI

//blueprint edit routine (sheet)
struct EditRoutineSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var routine: Routine
    
    @State private var title: String
    @State private var draftExercises: [DraftExercise]
    
    init(routine: Binding<Routine>) {
        self._routine = routine
        self._title = State(initialValue: routine.wrappedValue.name)
        self._draftExercises = State(initialValue: routine.wrappedValue.exercises.map {
            DraftExercise(name: $0.name, sets: $0.sets)
        })
    }
    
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
            .navigationTitle("Edit Routine")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveChanges()
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
    
    private func saveChanges() {
        routine.name = title
        routine.exercises = draftExercises
            .filter { !$0.name.isEmpty }
            .map { Exercise(name: $0.name, sets: $0.sets) }
    }
}
