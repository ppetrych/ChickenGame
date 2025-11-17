//
//  ContentView.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var settings: GameSettings
    @State private var path: [Int] = [] 
    
    var body: some View {
        NavigationStack(path: $path) {
            MainMenuView()
                .navigationDestination(for: Int.self) { level in
                    LevelView(level: level)
                        .environmentObject(settings)
                }
        }
    }
}

#Preview {
    ContentView()
}
