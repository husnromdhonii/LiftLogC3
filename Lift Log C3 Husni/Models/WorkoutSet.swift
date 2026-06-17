//
//  WorkoutSet.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import Foundation

//blueprint 1 baris set yang sedang dikerjakan
struct WorkoutSet: Identifiable {
    let id = UUID()
    var previousWeight: Double?  // placeholder, nanti dari history
    var previousReps: Int?       // placeholder, nanti dari history
    var weight: Double = 0
    var reps: Int = 0
    var isCompleted: Bool = false // ini check box
}
