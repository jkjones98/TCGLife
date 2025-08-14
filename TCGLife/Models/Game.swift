//
//  Game.swift
//  TCGLife
//
//  Created by Jack Jones on 19/07/2025.
//

import Foundation

struct Game: Identifiable, Codable {
    let id: UUID
    let player1Name: String
    let player2Name: String
    let player1FinalScore: Int
    let player2FinalScore: Int
    let duration: TimeInterval
    let date: Date
    let tcgName: String
    
    init(player1Name: String, player2Name: String, player1FinalScore: Int, player2FinalScore: Int, duration: TimeInterval, tcgName: String) {
        self.id = UUID()
        self.player1Name = player1Name
        self.player2Name = player2Name
        self.player1FinalScore = player1FinalScore
        self.player2FinalScore = player2FinalScore
        self.duration = duration
        self.date = Date()
        self.tcgName = tcgName
    }
}
