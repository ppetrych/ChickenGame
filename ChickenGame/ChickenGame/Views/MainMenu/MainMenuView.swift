//
//  MainMenuView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI


struct MainMenuView: View {
    @EnvironmentObject var settings: GameSettings
    
    var body: some View {
        ZStack {
            Image("mainBackgroundMain")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    NavigationLink {
                        HowToPlayView()
                    } label: {
                        Image("iconInfo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                    }
                    
                    Spacer()
                    
                    NavigationLink {
                        MenuView()
                    } label: {
                        Image("iconMenu")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                    }
                }
                .padding(.horizontal, 40)
                .padding(.top, 20)
                
                Spacer()
                
                Image("chicken_main")
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 900)
                    .padding(.bottom, -100)
                
                Spacer()
                
                NavigationLink {
                    LevelSelectView()
                } label: {
                    ZStack {
                        Image("button")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 260)

                        Text("PLAY")
                            .font(.system(size: 60, weight: .heavy))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.4), radius: 4)
                    }
                }
                .padding(.bottom, 40)
            }
        }
    }
}

struct MainMenuView_Previews: PreviewProvider {
    static var previews: some View {
        MainMenuView()
            .environmentObject(GameSettings())
    }
}

