//
//  LevelSelectView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct LevelSelectView: View {
    @EnvironmentObject var settings: GameSettings
    @Environment(\.dismiss) private var dismiss
    
    private let totalLevels = 9
    
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ZStack {
            GeometryReader { geo in
                Image("levelsBackgroundMain")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height * 1.22)
                    .offset(x: 0, y: -10)
                    .clipped()
                    .ignoresSafeArea()
            }
            
            VStack {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image("iconBack")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                    }
                    .padding(.horizontal, 2)
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Text("\(settings.totalCoins)")
                            .foregroundColor(.white)
                            .font(.system(size: 20, weight: .bold))
                        
                        Image("coinCoin")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 36, height: 36)
                    }
                    .padding(.trailing, 16)
                }
                .padding(.horizontal, 20)
                .padding(.top, 26)
                
                Text("CHANGE  LEVEL")
                    .font(.system(size: 30, weight: .heavy))
                    .foregroundColor(.white)
                    .padding(.top, 8)
                
                Spacer()
                
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(1...totalLevels, id: \.self) { level in
                        NavigationLink {
                            LevelView(level: level)
                        } label: {
                            LevelButton(level: level, isUnlocked: true)
                        }
                    }
                }
                .padding(.horizontal, 24)
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LevelSelectView()
            .environmentObject(GameSettings())
    }
}

