//
//  ScoreBar.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 17/11/2025.
//

import SwiftUI

struct ScoreBar: View {
    let label: String
    let value: Int
    
    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
            Spacer()
            Text(String(format: "%04d", value))
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.black)
                .padding(.horizontal, 16)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.green)
                )
        }
        .padding(.horizontal, 24)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ScoreBar(label: "SCORE", value: 12)
    }
}
