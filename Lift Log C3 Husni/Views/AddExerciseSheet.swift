//
//  AddExerciseSheet.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import SwiftUI

struct AddExerciseSheet: View {

    @Environment(\.dismiss) private var dismiss
    @Binding var activeExercises: [ActiveExercise]

    @State private var name: String = ""
    @State private var sets: Int = 3

    var body: some View {
        NavigationStack {
            Form {
                Section("Exercise Name") {
                    TextField("e.g. Lateral Raise", text: $name)
                }

                Section("Sets") {
                    Stepper("\(sets) sets", value: $sets, in: 1...10)
                }
            }
            .navigationTitle("Add Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        addExercise()
                        dismiss()
                    }
                    .disabled(name.isEmpty)
                }
            }
        }
    }

    private func addExercise() {
        let newExercise = ActiveExercise(
            name: name,
            sets: (1...sets).map { _ in WorkoutSet() }
        )

        activeExercises.append(newExercise)
    }
}

#Preview {
    AddExerciseSheet(
        activeExercises: .constant([])
    )
}
