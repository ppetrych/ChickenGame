//
//  GameSettings.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 15/11/2025.
//
import Foundation
import Combine

final class GameSettings: ObservableObject {
    private enum Keys {
        static let soundEnabled        = "soundEnabled"
        static let notificationsEnabled = "notificationsEnabled"
        static let vibrationEnabled    = "vibrationEnabled"
        static let playerName          = "playerName"
        static let selectedBallID      = "selectedBallID"
        static let maxUnlockedLevel    = "maxUnlockedLevel"
        static let totalCoins          = "totalCoins"

        static let email               = "email"
    }
    
    private let defaults = UserDefaults.standard
    
    @Published var soundEnabled: Bool {
        didSet { defaults.set(soundEnabled, forKey: Keys.soundEnabled) }
    }
    
    @Published var notificationsEnabled: Bool {
        didSet { defaults.set(notificationsEnabled, forKey: Keys.notificationsEnabled) }
    }
    
    @Published var vibrationEnabled: Bool {
        didSet { defaults.set(vibrationEnabled, forKey: Keys.vibrationEnabled) }
    }
    
    @Published var playerName: String {
        didSet { defaults.set(playerName, forKey: Keys.playerName) }
    }
    
    @Published var selectedBallID: Int {
        didSet { defaults.set(selectedBallID, forKey: Keys.selectedBallID) }
    }
    
    @Published var maxUnlockedLevel: Int {
        didSet { defaults.set(maxUnlockedLevel, forKey: Keys.maxUnlockedLevel) }
    }
    
    @Published var totalCoins: Int {
        didSet { defaults.set(totalCoins, forKey: Keys.totalCoins) }
    }
    
    @Published var email: String {
        didSet { defaults.set(email, forKey: Keys.email) }
    }
    
    init() {
        soundEnabled = defaults.object(forKey: Keys.soundEnabled) as? Bool ?? true
        notificationsEnabled = defaults.object(forKey: Keys.notificationsEnabled) as? Bool ?? true
        vibrationEnabled = defaults.object(forKey: Keys.vibrationEnabled) as? Bool ?? true
        
        playerName = defaults.string(forKey: Keys.playerName) ?? ""
        selectedBallID = defaults.object(forKey: Keys.selectedBallID) as? Int ?? 0
        maxUnlockedLevel = defaults.object(forKey: Keys.maxUnlockedLevel) as? Int ?? 9
        
        totalCoins = defaults.object(forKey: Keys.totalCoins) as? Int ?? 0
        
        email = defaults.string(forKey: Keys.email) ?? ""
    }
}
