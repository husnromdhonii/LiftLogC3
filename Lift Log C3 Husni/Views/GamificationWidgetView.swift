//
//  GamificationWidgetView.swift
//  Lift Log C3 Husni
//
//  Created by Muhammad Husni Romdhoni on 15/06/26.
//

import SwiftUI

struct GamificationWidgetView: View {
    
    var body: some View {
        
        VStack{
            HStack{
                VStack(alignment: .leading){
                    Text("Hi, Husni 👋")
                        .font(.title3.bold())
                    Text("Good Evening!")
                        .font(.headline)
                        .fontWeight(.regular)
                        .offset(y: -2)
                }
                Spacer()
                Image(systemName: "person.crop.circle.fill")
                    .font(.title)
            }
            .padding()
            ZStack {
                InactiveCapsuleSmall() //kiri
                    .offset(x:-146 , y: 0)
                InactiveCapsuleMedium() //kiri
                    .offset(x:-80 , y: 0)
                InactiveCapsuleSmall() //kanan
                    .offset(x:146 , y: 0)
                InactiveCapsuleMedium() //kanan
                    .offset(x:80 , y: 0)
                FireCapsuleView()
            }
            .padding()
            Text("Your last workout was:")
                .font(.subheadline)
            //                .fontWeight(.semibold)
                .foregroundStyle(Color(.secondaryLabel))
            Text("Yesterday | 59 mins")
                .font(.title.bold())
        }
        
        
    }
    
}

#Preview {
    
    ZStack {
        
        Color(.systemBackground)
            .ignoresSafeArea()
        
        GamificationWidgetView()
        
    }
    
}


