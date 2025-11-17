//
//  ToggleRow.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct ToggleRow: View {
    let title: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            Text(title.uppercased())
                .foregroundColor(.white)
                .font(.headline)
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
        }
    }
}



