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
    @State private var isExpanded = false
    
    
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
                        // hidden exercises — muncul saat expanded
                        if isExpanded {
                            ForEach(routine.exercises.dropFirst(3)) { exercise in
                                Divider()
                                    .padding(.horizontal)
                                HStack {
                                    Text(exercise.name)
                                        .foregroundStyle(.primary)
                                    Spacer()
                                    Text("\(exercise.sets) sets")
                                        .foregroundStyle(.secondary)
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 14)
                            }
                        }
                        
                        // toggle button — selalu di paling bawah
                        Divider()
                            .padding(.horizontal)
                        
                        Button {
                            withAnimation(.spring(duration: 0.3)) {
                                isExpanded.toggle()
                            }
                        } label: {
                            HStack {
                                Text(isExpanded ? "Minimize" : "+\(routine.exercises.count - 3) more")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 12)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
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


