//
//  LevelView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//
//

import SwiftUI
import Combine

struct LevelView: View {
    
    @EnvironmentObject var settings: GameSettings
    @Environment(\.dismiss) private var dismiss
    let level: Int
    
    
    private var config: LevelConfig {
        LevelConfig.config(for: level)
    }
    
    @State private var chickenOffsetX: CGFloat = 0
    @State private var eggOffsetX: CGFloat = 0
    @State private var eggOffsetY: CGFloat = -300
    
    @State private var score: Int = 0
    @State private var bestScore: Int = 0
    
    
    @State private var timeRemaining: Double = 0
    
    enum GameState {
        case playing
        case paused
        case win
        case lose
    }
    
    @State private var gameState: GameState = .playing
    
    @State private var gameTimer = Timer
        .publish(every: 0.016, on: .main, in: .common)
        .autoconnect()
    
    private let isPreview =
        ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                GeometryReader { geo in
                    Image("gameBackgroundMain")
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height * 1.22)
                        .offset(x: 2, y: -5)
                        .clipped()
                        .ignoresSafeArea()
                }
                
                VStack {
                    HStack {
                            Text("Eggs left: \(config.targetScore - score)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 10)
                            
                            Spacer()
                        
                        Spacer()

                        Text("TIME: \(max(0, Int(timeRemaining)))")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .bold))
                            .padding(.trailing, 10)
                        
                        HStack(spacing: 4) {
                            Text("\(settings.totalCoins)")
                                .foregroundColor(.white)
                                .font(.system(size:18, weight: .bold))
                            
                            Image("coinCoin")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 35, height: 35)
                        }
                        
                        Button {
                            togglePause()
                        } label: {
                            Image("pauseButton")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 70, height: 70)
                                .padding(.horizontal, 10)
                        }
                        .padding(.leading, 8)
                    }
                    .padding(.horizontal, 15)
                    .padding(.top, 1)
                    
                    Spacer()
                    
                    ZStack {
                        Image("eggNormal")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 60)
                            .position(
                                x: geo.size.width / 2 + eggOffsetX,
                                y: eggOffsetY
                            )
                        
                        Image("chickenMainGame")
                            .resizable()
                            .scaledToFit()
                            .frame(height: geo.size.height * 0.25)
                            .position(
                                x: geo.size.width / 2 + chickenOffsetX,
                                y: geo.size.height - 250
                            )
                    }
                    .frame(maxWidth: .infinity,
                           maxHeight: geo.size.height * 0.7)
                    
                    HStack {
                        Button {
                            moveChicken(direction: -1, in: geo)
                        } label: {
                            Text("◀︎")
                                .font(.system(size: 50, weight: .bold))
                                .foregroundColor(.white)
                                .padding()
                        }
                        
                        Spacer()
                        
                        Button {
                            moveChicken(direction: 1, in: geo)
                        } label: {
                            Text("▶︎")
                                .font(.system(size: 50, weight: .bold))
                                .foregroundColor(.white)
                                .padding()
                        }
                    }
                    .padding(.horizontal, 50)
                    .padding(.bottom, 30)
                }
                
                if gameState == .paused {
                    PauseOverlay(
                        onHome: { dismiss() },
                        onRestart: { restartLevel(in: geo) },
                        onResume: { gameState = .playing }
                    )
                }
                
                if gameState == .win {
                    WinLoseOverlay(
                        title: "YOU WIN!",
                        score: score,
                        bestScore: bestScore,
                        mainButtonTitle: "NEXT",
                        onMainButton: {
                            
                        },
                        onHome: { dismiss() },
                        onRestart: { restartLevel(in: geo) }
                    )
                }

                if gameState == .lose {
                    WinLoseOverlay(
                        title: "YOU LOSE!",
                        score: score,
                        bestScore: bestScore,
                        mainButtonTitle: "TRY AGAIN",
                        onMainButton: { restartLevel(in: geo) },
                        onHome: { dismiss() },
                        onRestart: { restartLevel(in: geo) }
                    )
                }

            }
            .onAppear {
                loadBestScore()
                timeRemaining = config.timeLimit
                if !isPreview {
                    resetEgg(in: geo)
                }
            }
            .onReceive(gameTimer) { _ in
                guard !isPreview else { return }
                updateGame(in: geo)
            }
            .navigationBarBackButtonHidden(true)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    // MARK: - Логіка руху та падіння
    
    private func moveChicken(direction: CGFloat, in geo: GeometryProxy) {
        guard gameState == .playing else { return }
        let step: CGFloat = 40
        let newX = chickenOffsetX + direction * step
        let limit = geo.size.width / 2 - 60
        chickenOffsetX = min(max(newX, -limit), limit)
    }
    
    private func togglePause() {
        switch gameState {
        case .playing: gameState = .paused
        case .paused:  gameState = .playing
        default: break
        }
    }
    
    private func updateGame(in geo: GeometryProxy) {
        guard gameState == .playing else { return }
        
        timeRemaining -= 0.016
        if timeRemaining <= 0 {
            timeRemaining = 0
            finishLevelByTime()
            return
        }
        
        let speed = config.eggSpeed
        eggOffsetY += speed
        
        let chickenY = geo.size.height - 140
        let chickenX = geo.size.width / 2 + chickenOffsetX
        let eggX = geo.size.width / 2 + eggOffsetX
        
        let verticalCatchZone: ClosedRange<CGFloat> = (chickenY - 80)...(chickenY - 10)
        let horizontalDistance = abs(chickenX - eggX)
        
        // Зловив яйце
        if verticalCatchZone.contains(eggOffsetY) && horizontalDistance < 60 {
            score += 1
            settings.totalCoins += 1
            resetEgg(in: geo)
        }
        
        if eggOffsetY > geo.size.height {
            resetEgg(in: geo)
        }

      
        if score == config.targetScore {
            finishLevelByTime()
        }
    }

    
    private func finishLevelByTime() {
        if score >= config.targetScore {
            gameState = .win
        } else {
            gameState = .lose
        }
        saveBestScore()
    }

    
    private func resetEgg(in geo: GeometryProxy) {
        eggOffsetY = -50
        let maxOffset = geo.size.width / 2 - 60
        eggOffsetX = CGFloat.random(in: -maxOffset...maxOffset)
    }
    
    private func restartLevel(in geo: GeometryProxy) {
        score = 0
        timeRemaining = config.timeLimit
        gameState = .playing
        resetEgg(in: geo)
    }
    
    // MARK: - Best score per level
    
    private var bestScoreKey: String {
        "bestScore_level_\(level)"
    }
    
    private func loadBestScore() {
        bestScore = UserDefaults.standard.integer(forKey: bestScoreKey)
    }
    
    private func saveBestScore() {
        if score > bestScore {
            bestScore = score
            UserDefaults.standard.set(bestScore, forKey: bestScoreKey)
        }
    }
}

#Preview {
    NavigationStack {
        LevelView(level: 1)
            .environmentObject(GameSettings())
    }
}
