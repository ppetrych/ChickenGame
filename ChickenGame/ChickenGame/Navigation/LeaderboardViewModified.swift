//
//  LeaderboardViewModified.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 17/11/2025.
//

import SwiftUI

struct LeaderboardViewModified: View {
        let leaderboard = [
        ("USERNAME", 100),
        ("USERNAME", 90),
        ("USERNAME", 80),
        ("USERNAME", 70),
        ("USERNAME", 60),
        ("USERNAME", 50),
        ("USERNAME", 40),
        ("USERNAME", 30),
        ("USERNAME", 20),
        ("USERNAME", 10)
    ]
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Image("mainBackgroundMain")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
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
                    .padding(.horizontal, 20)
                    
                    Spacer()
                }
                .padding(.top, 16)
                
                ZStack {
                    Image("backgroundPanel")
                        .resizable()
                        .scaledToFill()
                        .frame(width: UIScreen.main.bounds.width * 0.9)
                        .padding(.top, 60)
                    
                    VStack(spacing: 18) {
                        Text("LEADERBOARD")
                            .font(.system(size: 30, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.top, 20)
                        
                        List(leaderboard, id: \.0) { player in
                            HStack {
                                Image("levelButtonActive") 
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                                    
                                
                                Text(player.0)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.black)
                                
                                Spacer()
                                
                                Text("\(player.1)")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.black)
                            }
                            .padding(.vertical, 8)
                        }
                        .listStyle(PlainListStyle())
                    }
                    .padding(.top, 50)
                    .padding(.horizontal, 32)
                    .frame(minWidth: 200, maxWidth: 500,
                           minHeight: 200, maxHeight: 580,
                           alignment: .center)
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    NavigationStack {
        LeaderboardViewModified()
    }
}

