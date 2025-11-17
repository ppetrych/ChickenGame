//
//  LevelButtonView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct LevelButton: View {
    let level: Int
    let isUnlocked: Bool
    
    var body: some View {
        ZStack {
            Image(isUnlocked ? "levelButtonActive" : "levelButtonLocked")
                .resizable()
                .scaledToFit()
                .frame(height: 90)
            
            if isUnlocked {
                Text("\(level)")
                    .font(.system(size: 28, weight: .heavy))
                    .foregroundColor(.white)
            } else {
                Image(systemName: "lock.fill")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
            }
        }
    }
}

