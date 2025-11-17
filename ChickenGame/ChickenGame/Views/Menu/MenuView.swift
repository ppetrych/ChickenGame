//
//  MenuView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct MenuView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var settings: GameSettings
    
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
                    
                    Spacer()
                    
                    
                }
                .padding(.horizontal, 30)
                .padding(.top, 16)
                
                Spacer()
                
                ZStack {
                    Image("backgroundPanel")
                        .resizable()
                        .scaledToFit()
                        .frame(width: UIScreen.main.bounds.width * 0.9)
                        .padding(.top, 60)
                    
                    VStack(spacing: 18) {
                        Text("MENU")
                            .font(.system(size: 26, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.top, 20)
                        
                        NavigationLink {
                            ProfileView()
                        } label: {
                            MenuItemButton(title: "PROFILE")
                        }
                        
                        NavigationLink {
                            SettingsView()
                        } label: {
                            MenuItemButton(title: "SETTINGS")
                        }
                        
                        NavigationLink {
                            LeaderboardViewModified()
                        } label: {
                            MenuItemButton(title: "LEADERBOARD")
                        }
                        
                        NavigationLink {
                            PrivacyPolicyViewModified()
                        } label: {
                            MenuItemButton(title: "PRIVACY\nPOLICY")
                        }
                        
                        NavigationLink {
                            TermsOfUseViewModified()
                        } label: {
                            MenuItemButton(title: "TERM\nOF USE")
                        }
                        
                      Spacer()
                    }
                    .padding(.top, 50)
                    .padding(.horizontal, 32)
                    .frame(minWidth: 200, maxWidth: 500,
                           minHeight: 200, maxHeight: 580,
                           alignment: .center)


                }
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - Кнопка пункту меню

struct MenuItemButton: View {
    let title: String
    var width: CGFloat = 190
    
    var body: some View {
        ZStack {
            Image("button")
                .resizable()
                .scaledToFit()
                .frame(width: width)
            
            Text(title)
                .font(.system(size: 18, weight: .heavy))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
    }
}

// MARK: - Заглушки екранів (можеш замінити на свої View)

struct LeaderboardView: View {
    var body: some View {
        Text("Leaderboard")
            .font(.largeTitle.bold())
    }
}

struct PrivacyPolicyView: View {
    var body: some View {
        Text("Privacy Policy")
            .font(.largeTitle.bold())
    }
}

struct TermsOfUseView: View {
    var body: some View {
        Text("Terms of Use")
            .font(.largeTitle.bold())
    }
}


#Preview {
    NavigationStack {
        MenuView()
            .environmentObject(GameSettings())
    }
}

