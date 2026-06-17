//
//  Routine.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import Foundation

//blueprint routine
struct Routine: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var lastDone: String
    var exercises: [Exercise]
}
