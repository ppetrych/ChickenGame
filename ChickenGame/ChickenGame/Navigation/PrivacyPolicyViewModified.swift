//
//  PrivacyPolicyViewModified.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 17/11/2025.
//

import SwiftUI

struct PrivacyPolicyViewModified: View {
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
                    
                    VStack {
                        Text("PRIVACY POLICY")
                            .font(.system(size: 30, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.top, 20)
                        
                        Text("TEXT")
                            .font(.system(size: 20, weight: .regular))
                            .foregroundColor(.white)
                            .padding()
                            .multilineTextAlignment(.leading)
                        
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
            .padding()
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    NavigationStack {
        PrivacyPolicyViewModified()
    }
}
