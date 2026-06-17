//
//  ActiveExercise.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import Foundation

//blueprint 1 exercise di dalam sesi workout
struct ActiveExercise: Identifiable {
    let id = UUID()
    var name: String
    var sets: [WorkoutSet]
}
