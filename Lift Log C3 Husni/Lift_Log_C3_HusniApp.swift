//
//  Lift_Log_C3_HusniApp.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 11/06/26.
//

import SwiftUI
import SwiftData

@main
struct Lift_Log_C3_HusniApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
                .tint(.yellow)
        }
        
        .modelContainer(for: WorkoutLog.self)
    }
}
