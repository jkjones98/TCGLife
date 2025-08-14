//
//  ContentView.swift
//  TCGLife
//
//  Created by Jack Jones on 29/06/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var gameManager = GameManager()
    let tcgNames: [TradingCardGames] = Bundle.main.decode("tradingCardGames.json")
    let columns = [
        GridItem(.adaptive(minimum: 300))
    ]
    @State private var navigationPath = NavigationPath()
    @State private var showGameHistory = false
    @State private var showGameSettings = false
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ScrollView {
                Text("Choose which TCG you are playing")
                LazyVGrid(columns: columns) {
                    ForEach(tcgNames) { tcg in
                        NavigationLink(value: tcg) {
                            TcgButton(tcgName: tcg.name, tcgLogo: tcg.tcgLogo)
                        }
                    }
                }
                .padding([.horizontal, .bottom])
            }
            .toolbar() {
                Menu {
                    // Create new view that can take the user in to settings or to view game history
                    Button("Settings") {
                        showGameSettings.toggle()
                    }
                    Button("Game History") {
                        showGameHistory.toggle()
                    }
                } label: {
                    Image(systemName: "gearshape.fill")
                }
            }
            .navigationDestination(for: TradingCardGames.self) { tcg in
                switch tcg.id {
                case "yugioh":
                    YuGiOhGameView(tcgName: tcg.name, gameManager: gameManager)
                        .navigationBarBackButtonHidden(true)
                        .ignoresSafeArea(.all, edges: [.bottom, .trailing, .leading])
                case "onepiece":
                    OnePieceGameView()
                case "pokemon":
                    PokemonGameView()
                case "mtg":
                    MtgGameView()
                default:
                    YuGiOhGameView(tcgName: tcg.name, gameManager: gameManager)
                        .navigationBarBackButtonHidden(true)
                        .ignoresSafeArea(.all, edges: [.bottom, .trailing, .leading])
                }
                
                
            }
            .sheet(isPresented: $showGameHistory) {
                NavigationView {
                    GameHistoryView(games: gameManager.gameHistory)
                        .navigationTitle("Game History")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button("Done") {
                                    showGameHistory.toggle()
                                }
                            }
                        }
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

struct TcgButton: View {
    let tcgName: String
    let tcgLogo: String
    
    var body: some View {
        VStack() {
            Image(tcgLogo)
                .resizable()
                .frame(width: 200, height: 100)
        }
        .frame(maxWidth: .infinity)
        .clipShape(.rect(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(.gray)
        )
        .padding()
    }
}

#Preview {
    ContentView()
}
