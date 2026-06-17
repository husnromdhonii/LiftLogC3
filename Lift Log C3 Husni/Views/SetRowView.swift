//
//  SetRowView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import SwiftUI

struct SetRowView: View {

    @Binding var set: WorkoutSet
    let index: Int

    @State private var editingField: SetField?
    @FocusState private var focusedField: SetField?

    enum SetField: Hashable {
        case weight
        case reps
    }

    var body: some View {

        HStack {

            Text("\(index + 1)")
                .frame(width: 30)

            Spacer()

            Text(previousText)
                .foregroundStyle(
                    set.isCompleted
                    ? .primary
                    : .secondary
                )
                .frame(width: 80)

            Spacer()

            // WEIGHT

            if editingField == .weight {

                TextField(
                    "",
                    text: Binding(
                        get: {
                            set.weight == 0
                            ? ""
                            : weightText(set.weight)
                        },
                        set: { value in

                            let normalized = value
                                .replacingOccurrences(
                                    of: ",",
                                    with: "."
                                )

                            set.weight =
                                Double(normalized) ?? 0

                        }
                    )
                )
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.center)
                .frame(width: 50)
                .padding(.vertical, 6)
                .background(Color(.systemGray6))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(
                            Color.gray.opacity(0.3)
                        )
                )
                .focused(
                    $focusedField,
                    equals: .weight
                )
                .onSubmit {
                    editingField = nil
                }

            } else {

                Button {

                    editingField = .weight

                    DispatchQueue.main.asyncAfter(
                        deadline: .now() + 0.1
                    ) {
                        focusedField = .weight
                    }

                } label: {

                    Text(
                        set.weight == 0
                        ? "-"
                        : weightText(set.weight)
                    )
                    .frame(width: 50)
                    .padding(.vertical, 6)
                    .background(
                        Color(.systemGray6)
                    )
                    .overlay(
                        RoundedRectangle(
                            cornerRadius: 8
                        )
                        .stroke(
                            Color.gray.opacity(0.3)
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                }
                .buttonStyle(.plain)

            }

            Spacer()

            // REPS

            if editingField == .reps {

                TextField(
                    "",
                    text: Binding(
                        get: {
                            set.reps == 0
                            ? ""
                            : "\(set.reps)"
                        },
                        set: { value in
                            set.reps = Int(value) ?? 0
                        }
                    )
                )
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.center)
                .frame(width: 50)
                .padding(.vertical, 6)
                .background(Color(.systemGray6))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(
                            Color.gray.opacity(0.3)
                        )
                )
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .focused(
                    $focusedField,
                    equals: .reps
                )
                .onSubmit {
                    editingField = nil
                }

            } else {

                Button {

                    editingField = .reps

                    DispatchQueue.main.asyncAfter(
                        deadline: .now() + 0.1
                    ) {
                        focusedField = .reps
                    }

                } label: {

                    Text(
                        set.reps == 0
                        ? "-"
                        : "\(set.reps)"
                    )
                    .frame(width: 50)
                    .padding(.vertical, 6)
                    .background(
                        Color(.systemGray6)
                    )
                    .overlay(
                        RoundedRectangle(
                            cornerRadius: 8
                        )
                        .stroke(
                            Color.gray.opacity(0.3)
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                }
                .buttonStyle(.plain)

            }

            Spacer()

            Button {

                set.isCompleted.toggle()

            } label: {

                Image(
                    systemName:
                        set.isCompleted
                    ? "checkmark.circle.fill"
                    : "circle"
                )
                .foregroundStyle(
                    set.isCompleted
                    ? .green
                    : .gray
                )
                .font(.title2)

            }
            .buttonStyle(.plain)
            .frame(width: 28)

        }
        .opacity(
            set.isCompleted
            ? 1.0
            : 0.4
        )
    }

    private var previousText: String {
        
        if let w = set.previousWeight,
           let r = set.previousReps {

            return "\(weightText(w))kg x \(r)"

        }

        return "-"

    }
    
    private func weightText(_ value: Double) -> String {

        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return "\(Int(value))"
        }

        return String(format: "%.1f", value)

    }

}

#Preview("In Progress") {

    SetRowView(

        set: .constant(

            WorkoutSet(

                previousWeight: 40,

                previousReps: 10,

                weight: 42.5,

                reps: 8,

                isCompleted: false

            )

        ),

        index: 0

    )

}

#Preview("Completed") {

    SetRowView(

        set: .constant(

            WorkoutSet(

                previousWeight: 40,

                previousReps: 10,

                weight: 42.5,

                reps: 8,

                isCompleted: true

            )

        ),

        index: 1

    )

}
