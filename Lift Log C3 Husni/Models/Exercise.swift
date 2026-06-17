//
//  Exercise.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 12/06/26.
//

import Foundation

//blueprint exercise (singular)
struct Exercise: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let sets: Int
}
