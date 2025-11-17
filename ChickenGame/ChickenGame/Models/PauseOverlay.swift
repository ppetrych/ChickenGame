//
//  PauseOverlay.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 17/11/2025.
//

import SwiftUI

struct PauseOverlay: View {
    let onHome: () -> Void
    let onRestart: () -> Void
    let onResume: () -> Void
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("PAUSED")
                    .font(.system(size: 70, weight: .heavy))
                    .foregroundColor(.white)
                
                HStack(spacing: 40) {
                    Button(action: onHome) {
                        Text("HOME")
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(.white)
                            .underline()
                    }
                    
                    Button(action: onRestart) {
                        Text("RESTART")
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(.white)
                            .underline()
                    }
                }
                
                Button(action: onResume) {
                    ZStack {
                        Image("button")  
                            .resizable()
                            .scaledToFit()
                            .frame(width: 220)
                        
                        Text("PLAY")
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
    PauseOverlay(
        onHome: {},
        onRestart: {},
        onResume: {}
    )
}
