//
//  LevelConfig.swift
//  ChickenGame
//
//  Created by Vasyl Petrych on 17/11/2025.
//

import Foundation   
import SwiftUI

struct LevelConfig {
    let timeLimit: Double
    let targetScore: Int
    let eggSpeed: CGFloat
}

extension LevelConfig {
    static func config(for level: Int) -> LevelConfig {
        switch level {
        case 1:
            return LevelConfig(
                timeLimit: 35,
                targetScore: 10,
                eggSpeed: 3
            )
        case 2:
            return LevelConfig(
                timeLimit: 25,
                targetScore: 12,
                eggSpeed: 3.5
            )
        case 3:
            return LevelConfig(
                timeLimit: 20,
                targetScore: 15,
                eggSpeed: 4
            )
       
        default:
            return LevelConfig(
                timeLimit: 15,
                targetScore: 15,
                eggSpeed: 7
            )
        }
    }
}
