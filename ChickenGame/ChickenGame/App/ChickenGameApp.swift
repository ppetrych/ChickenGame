//
//  ChickenGameApp.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//

import SwiftUI

@main
struct ChickenGameApp: App {
    
    @StateObject private var settings = GameSettings()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(settings)
        }
    }
}
