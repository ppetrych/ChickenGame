//
//  MenuSquareView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct MenuSquare: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.headline)
            .multilineTextAlignment(.center)
            .padding()
            .frame(maxWidth: .infinity, minHeight: 70)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.purple)
            )
            .foregroundColor(.white)
            .shadow(radius: 5)
    }
}



