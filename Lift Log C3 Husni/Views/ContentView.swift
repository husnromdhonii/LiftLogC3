//
//  ContentView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 11/06/26.
//

import SwiftUI
import Combine

//main view
struct ContentView: View {
    
    @State private var showingNewRoutineSheet = false
    
    //placeholder exercise
    @State private var routines: [Routine] = [
        Routine(
            name: "Push Day",
            lastDone: "Last done 2 days ago",
            exercises: [
                Exercise(name: "Bench Press", sets: 4),
                Exercise(name: "Bicep Curl", sets: 4),
                Exercise(name: "Incline Bench Press", sets: 4),
                Exercise(name: "Tricep Pushdown", sets: 4),
                Exercise(name: "Overhead Press", sets: 4)
            ]
        ),
        Routine(
            name: "Pull Day",
            lastDone: "Last done 3 days ago",
            exercises: [
                Exercise(name: "Deadlift", sets: 4),
                Exercise(name: "Lat Pulldown", sets: 3),
                Exercise(name: "Barbell Row", sets: 3)
            ]
        )
    ]
    
    var body: some View {
        TabView {
            // Tab 1: Routines
            NavigationStack {
                ScrollView {
                    VStack(spacing: 60) {
                        
//                        WelcomeBannerView()
                        
//                        GamificationWidgetView() 
                        
                        //top section
                        VStack(spacing: 20) {
                            HStack {
                                Text("New Routine")
                                    .font(.title)
                                    .fontWeight(.bold)
                                Spacer()
                            }
                            
                            //button new routine
                            Button(action: {
                                showingNewRoutineSheet = true
                            }) {
                                VStack(spacing: 12) {
                                    Image(systemName: "plus.circle")
                                        .font(.system(size: 32))
                                    
                                    Text("Create New Routine")
                                        .font(.title3.bold())
                                }
                                .foregroundStyle(Color.blue)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 32)
                                .background(.background)
                                .clipShape(RoundedRectangle(cornerRadius: 40, style: .continuous))
                                .cardShadow()
                            }
                            .sheet(isPresented: $showingNewRoutineSheet) {
                                NewRoutineSheet(routines: $routines)
                            }
                        }
                        
                        //bottom section
                        VStack(spacing: 20) {
                            HStack {
                                Text("My Routine")
                                    .font(.title)
                                    .fontWeight(.bold)
                                Spacer()
                            }
                            
                            VStack(spacing: 20) {
                                ForEach($routines) { $routine in
                                    RoutineCardView(routine: $routine)
                                }
                            }
                        }
                        
                        Spacer()
                    }
                    .padding(16)
                
                    
                }
                .navigationDestination(for: Routine.self) { routine in
                    WorkoutSessionView(routine: routine)
                }
                .background(Color(.secondarySystemBackground).ignoresSafeArea())
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .tabItem {
                Label("Routines", systemImage: "list.bullet")
            }
            
            // Tab 2: History 
            HistoryView()
                .tabItem {
                    Label("History", systemImage: "clock.arrow.circlepath")
                }
        }
    }
}

#Preview {
    ContentView()
}
