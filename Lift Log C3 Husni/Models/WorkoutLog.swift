//
//  WorkoutLog.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 14/06/26.
//

import Foundation
import SwiftData

// rekaman 1 sesi workout yang sudah selesai
@Model
class WorkoutLog {
    var routineName: String
    var date: Date
    var durationSeconds: Int
    
    @Relationship(deleteRule: .cascade)
    var exercises: [LoggedExercise]
    
    init(routineName: String, date: Date, durationSeconds: Int, exercises: [LoggedExercise]) {
        self.routineName = routineName
        self.date = date
        self.durationSeconds = durationSeconds
        self.exercises = exercises
    }
}

// rekaman 1 exercise dalam sesi
@Model
class LoggedExercise {
    var name: String
    
    @Relationship(deleteRule: .cascade)
    var sets: [LoggedSet]
    
    init(name: String, sets: [LoggedSet]) {
        self.name = name
        self.sets = sets
    }
}

// rekaman 1 set dalam exercise
@Model
class LoggedSet {
    var weight: Double
    var reps: Int
    
    init(weight: Double, reps: Int) {
        self.weight = weight
        self.reps = reps
    }
}
