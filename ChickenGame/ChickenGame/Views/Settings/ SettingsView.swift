//
//  SettingsView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settings: GameSettings
    @Environment(\.dismiss) private var dismiss
    
    @State private var soundEnabled: Bool = true
    @State private var notificationsEnabled: Bool = true
    @State private var vibrationEnabled: Bool = true
    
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
                .padding(.horizontal, 40)
                .padding(.top, 16)
                
                Spacer()
                
                ZStack {
                    Image("backgroundPanel")
                        .resizable()
                        .scaledToFit()
                        .frame(width: UIScreen.main.bounds.width * 0.99,
                               height: 480)
                    
                    VStack(spacing: 40) {
                        Text("SETTINGS")
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.top, 40)
                        
                        settingToggle(title: "SOUND", binding: $soundEnabled)
                        settingToggle(title: "NOTIFICATION", binding: $notificationsEnabled)
                        settingToggle(title: "VIBRATION", binding: $vibrationEnabled)
                        
                        Spacer()
                    }
                    .padding(.top, 50)
                    .padding(.horizontal, 40)
                }
                
                Spacer()
                
                Button {
                    settings.soundEnabled = soundEnabled
                    settings.notificationsEnabled = notificationsEnabled
                    settings.vibrationEnabled = vibrationEnabled
                    dismiss()
                } label: {
                    ZStack {
                        Image("button")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 280)
                        
                        Text("SAVE")
                            .font(.system(size: 60, weight: .heavy))
                            .foregroundColor(.white)
                            .shadow(radius: 4)
                    }
                }
                .padding(.bottom, 30)
                
            }
            
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            soundEnabled = settings.soundEnabled
            notificationsEnabled = settings.notificationsEnabled
            vibrationEnabled = settings.vibrationEnabled
        }
    }
}

private func settingToggle(title: String, binding: Binding<Bool>) -> some View {
    HStack {
        Text(title)
            .foregroundColor(.white)
            .font(.system(size: 18, weight: .bold))
        Spacer()
        Toggle("", isOn: binding)
            .labelsHidden()
    }
    .padding(.horizontal, 32)
}


struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(GameSettings())
    }
}
