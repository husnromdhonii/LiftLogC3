//
//  RoutineCardView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import SwiftUI

//blueprint card
struct RoutineCardView: View {
    @Binding var routine: Routine
    @State private var showingEditSheet = false
    
    var body: some View {
        //widget
        VStack(spacing: 20) {
            VStack(spacing: 16) {
                HStack {
                    //icon
                    HStack {
                        Image(systemName: "dumbbell.fill")
                    }
                    .foregroundStyle(Color.blue)
                    .frame(width: 22, height: 22)
                    .padding()
                    .background(Color.blue.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    //headline+sub
                    VStack(alignment: .leading) {
                        Text(routine.name)
                            .font(.headline)
                        Text(routine.lastDone)
                            .font(.subheadline)
                            .foregroundStyle(Color.secondary)
                    }
                    Spacer()
                    //button edit
                    Button(action: {
                        showingEditSheet = true
                    }) {
                        Text("Edit")
                            .font(.subheadline)
                            .foregroundStyle(.blue)
                    }
                    .sheet(isPresented: $showingEditSheet) {
                        EditRoutineSheet(routine: $routine)
                    }
                }
                
                // ganti List jadi VStack manual
                VStack(spacing: 0) {
                    ForEach(Array(routine.exercises.prefix(3).enumerated()), id: \.element.id) { index, exercise in
                        HStack {
                            Text(exercise.name)
                            Spacer()
                            Text("\(exercise.sets) sets")
                                .foregroundColor(.gray)
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 14)
                        
                        if index < min(routine.exercises.count, 3) - 1 {
                            Divider()
                                .padding(.horizontal)
                        }
                    }
                    
                    if routine.exercises.count > 3 {
                        Divider()
                            .padding(.horizontal)
                        
                        HStack {
                            Text("+\(routine.exercises.count - 3) more")
                                .foregroundColor(.gray)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 12)
                    }
                }
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            //button
            NavigationLink(value: routine) {
                Label("Start Workout", systemImage: "play.fill")
                    .font(.title3.bold())
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.blue)
            .controlSize(.large)
        }
        .padding(22)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 40, style: .continuous))
        .cardShadow()
    }
}
//#Preview {
//    RoutineCardView()
//}


