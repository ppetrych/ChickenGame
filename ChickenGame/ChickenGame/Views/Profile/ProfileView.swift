//
//  ProfileView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var settings: GameSettings
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var selectedBallID: Int = 0
    
    var body: some View {
        ZStack {
            Image("mainBackgroundMain")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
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
                    .padding(.top, -100)
                    Spacer()
                }
                .padding(.top, 16)
                
                VStack(alignment: .leading, spacing: 16) {
                    ZStack {
                        Image("defaultProfileImage")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white, lineWidth: 3))
                    }
                    
                    Text("Player name")
                        .bold()
                        .font(.title3)
                        .foregroundColor(.white)
                    
                    TextField("Enter your name", text: $name)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.bottom, 10)
                    
                    Text("Email")
                        .bold()
                        .font(.title3)
                        .foregroundColor(.white)
                    
                    TextField("Enter your email", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.bottom, 10)
                    
                }
                .padding()
                .background(
                    Image("backgroundPanel")
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, maxHeight: 350)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                )
                .padding(.horizontal)
                
                Button {
                    settings.playerName = name
                    settings.email = email
                    settings.selectedBallID = selectedBallID
                } label: {
                    ZStack {
                        Image("button")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 380, height: 120)
                        
                        Text("SAVE")
                            .font(.title.bold())
                            .foregroundColor(.white)
                            .shadow(radius: 4)
                    }
                }
                .padding(.bottom, 30)
            }
            .padding()
        }
        .onAppear {
            name = settings.playerName
            email = settings.email
            selectedBallID = settings.selectedBallID
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    ProfileView()
        .environmentObject(GameSettings())
}

