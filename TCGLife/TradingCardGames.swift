//
//  TradingCardGames.swift
//  TCGLife
//
//  Created by Jack Jones on 01/07/2025.
//

import Foundation

struct TradingCardGames: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    
    var tcgLogo: String {
        "\(id)"
    }
}
