//
//  CardShadow.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 13/06/26.
//

import Foundation
import SwiftUI

//blueprint shadow
extension View {
    func cardShadow() -> some View {
        self.shadow(color: .black.opacity(0.065), radius: 8, x: 0, y: 4)
    }
}
