//
//  HowToPlayView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct HowToPlayView: View {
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
                    Spacer()
                }
                .padding(.horizontal, 40)
                .padding(.top, 16)
                
                Spacer()
                
                GeometryReader { geo in
                    VStack {
                        Image("backgroundPanel")
                            .resizable()
                            .scaledToFit()
                            .frame(width: geo.size.width * 0.9)
                            .overlay(
                                VStack(spacing: 16) {
                                    Text("HOW  TO  PLAY")
                                        .font(.system(size: 24, weight: .heavy))
                                        .foregroundColor(.white)
                                        .padding(.top, 18)
                                    
                                    ScrollView {
                                        Text("""
• Крок 1: натисни PLAY на головному екрані.
• Крок 2: обери рівень.
• Крок 3: керуй куркою/м’ячем, уникай перешкод та збирай монети.
• Крок 4: проходь рівні, щоб відкривати нові.
""")
                                        .font(.system(size: 16))
                                        .foregroundColor(.white)
                                        .multilineTextAlignment(.leading)
                                        .padding(.horizontal, 24)
                                        .padding(.bottom, 24)
                                    }
                                }
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                            )
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                }
                .frame(height: 500) 
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct HowToPlayView_Previews: PreviewProvider {
    static var previews: some View {
        HowToPlayView()
    }
}
