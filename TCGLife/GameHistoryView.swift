//
//  GameHistoryView.swift
//  TCGLife
//
//  Created by Jack Jones on 29/06/2025.
//

import SwiftUI

struct GameHistoryView: View {
    let games: [Game]
    
    var body: some View {
        List(games.reversed()) { game in
            VStack() {
                Text("\(game.tcgName)")
                    .font(.title)
                HStack {
                    Text("\(game.player1Name): \(game.player1FinalScore)")
                    Spacer()
                    Text("vs")
                    Spacer()
                    Text("\(game.player2Name): \(game.player2FinalScore)")
                }
                .font(.headline)
                
                HStack {
                    Text(game.date, style: .date)
                    Spacer()
                    Text("Duration: \(formatDuration(game.duration))")
                }
            }
            
            
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
