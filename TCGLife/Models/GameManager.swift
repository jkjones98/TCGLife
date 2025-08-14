//
//  GameManager.swift
//  TCGLife
//
//  Created by Jack Jones on 19/07/2025.
//

import Foundation
import SwiftUICore

class GameManager: ObservableObject {
    @Published var tcgName: String = "No name passed"
    @Published var defaultLifePoints: Int = 8000
    @Published var player1Name: String = "Player 1"
    @Published var player2Name: String = "Player 2"
    @Published var player1LifePoints: Int = 8000
    @Published var player2LifePoints: Int = 8000
    @Published var gameHistory: [Game] = []
    @Published var isGameActive: Bool = false
    @Published var gameStartTime: Date?
    @Published var elapsedTime: TimeInterval = 0
    private var timer: Timer?
    // Make player its own class/struct that stores a name and life points and have GameManager create an array of players - 2 by default for most games and then more can be added for magic up to 6 max
    
    init() {
        loadGameHistory()
    }
    
    func startGame() {
        player1LifePoints = defaultLifePoints
        player2LifePoints = defaultLifePoints
        isGameActive = true
        gameStartTime = Date()
        startTimer()
    }
    
    func endGame() {
        guard isGameActive else { return }
        stopTimer()
        let duration = Date().timeIntervalSince(gameStartTime ?? Date())
        let game = Game(
            player1Name: player1Name,
            player2Name: player2Name,
            player1FinalScore: player1LifePoints,
            player2FinalScore: player2LifePoints,
            duration: duration,
            tcgName: tcgName
        )
        gameHistory.append(game)
        saveGameHistory()
        isGameActive = false
        gameStartTime = nil
        elapsedTime = 0
        defaultLifePoints = 8000
        player1Name = "Player 1"
        player2Name = "Player 2"
        player1LifePoints = defaultLifePoints
        player2LifePoints = defaultLifePoints
    }
    
    func abandonGame() {
        guard isGameActive else { return }
        stopTimer()
        isGameActive = false
        gameStartTime = nil
        elapsedTime = 0
        defaultLifePoints = 8000
        player1Name = "Player 1"
        player2Name = "Player 2"
        player1LifePoints = defaultLifePoints
        player2LifePoints = defaultLifePoints
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self = self,
                  let startTime = self.gameStartTime else { return }
            self.elapsedTime = Date().timeIntervalSince(startTime)
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func changeDefaultLifePoints(newDefault: Int) {
        defaultLifePoints = newDefault
        player1LifePoints = defaultLifePoints
        player2LifePoints = defaultLifePoints
    }
    
    func adjustLifePoints(forPlayer1: Bool, by amount: Int) {
        if forPlayer1 {
            player1LifePoints += amount
            if player1LifePoints < 0 { player1LifePoints = 0 }
        } else {
            player2LifePoints += amount
            if player2LifePoints < 0 { player2LifePoints = 0 }
        }
        
        if player1LifePoints == 0 || player2LifePoints == 0 {
            endGame()
        }
    }
    
    private func saveGameHistory() {
        if let encoded = try? JSONEncoder().encode(gameHistory) {
            UserDefaults.standard.set(encoded, forKey: "GameHistory")
        }
    }
    
    private func loadGameHistory() {
        if let data = UserDefaults.standard.data(forKey: "GameHistory"),
            let decoded = try? JSONDecoder().decode([Game].self, from: data) {
            gameHistory = decoded
        }
    }
}
