//
//  WinLoseOverlay.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 17/11/2025.
//

import SwiftUI

struct WinLoseOverlay: View {
    let title: String
    let score: Int
    let bestScore: Int
    let mainButtonTitle: String
    let onMainButton: () -> Void
    let onHome: () -> Void
    let onRestart: () -> Void
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text(title)
                    .font(.system(size: 32, weight: .heavy))
                    .foregroundColor(.white)
                
                VStack(spacing: 10) {
                    ScoreBar(label: "SCORE", value: score)
                    ScoreBar(label: "BEST", value: bestScore)
                }
                .padding(.vertical, 8)
                
                HStack(spacing: 40) {
                    Button("HOME", action: onHome)
                        .foregroundColor(.white)
                        .font(.system(size: 30, weight: .bold))
                        .underline()
                    
                    Button("RESTART", action: onRestart)
                        .foregroundColor(.white)
                        .font(.system(size: 30, weight: .bold))
                        .underline()
                }
                
                Button(action: onMainButton) {
                    ZStack {
                        Image("button")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 220)
                        
                        Text(mainButtonTitle)
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(.white)
                    }
                }
                .padding(.top, 10)
            }
            .padding()
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        WinLoseOverlay(
            title: "YOU WIN!",
            score: 10,
            bestScore: 10,
            mainButtonTitle: "NEXT",
            onMainButton: {},
            onHome: {},
            onRestart: {}
        )
    }
}
