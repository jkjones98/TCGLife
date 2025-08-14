//
//  YGOGameSetupView.swift
//  TCGLife
//
//  Created by Jack Jones on 02/08/2025.
//

import SwiftUI

struct YGOGameSetupView: View {
    let tcgName: String
    @ObservedObject var gameManager: GameManager
    @State private var openSettings = false
    @State private var showAbandonAlert = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        HStack {
            VStack(alignment: .trailing) {
                Menu {
                    Button("Game Settings") {
                        openSettings.toggle()
                    }
                    
                    if !gameManager.isGameActive {
                        Button("Abandon Game") {
                                dismiss()
                        }
                    } else {
                        Button("Abandon Game") {
                                showAbandonAlert = true
                        }
                    }
                    
                    
                } label: {
                    Image(systemName: "gearshape.fill")
                        .font(.largeTitle)
                        .foregroundStyle(Color.blue)
                }
            }
            .alert("Are you sure you wish to abandon the game?", isPresented: $showAbandonAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Abandon") {
                    gameManager.abandonGame()
                    dismiss()
                }
            }
            .frame(maxWidth: .infinity)
            .sheet(isPresented: $openSettings) {
                NavigationView {
                    SettingsView(
                        lifePoints: String(gameManager.defaultLifePoints),
                        changeStartLifePoints: { gameManager.changeDefaultLifePoints(newDefault: $0) },
                        gameManager: gameManager
                    )
                        .navigationTitle("Game History")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button("Done") {
                                    openSettings.toggle()
                                }
                            }
                        }
                }
                
            }
            
            Text(gameManager.isGameActive ? formatTime(gameManager.elapsedTime): "00:00")
                .monospacedDigit()
            
            VStack(alignment: .leading) {
                if !gameManager.isGameActive {
                    Button(action: {
                        gameManager.tcgName = tcgName
                        gameManager.startGame()
                    }) {
                        Image(systemName: "play.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(Color.green)
                    }
                } else {
                    Button(action: {
                        gameManager.endGame()
                    }) {
                        Image(systemName: "stop.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(Color.red)
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
    }
    
    private func formatTime(_ timeInterval: TimeInterval) -> String {
        let minutes = Int(timeInterval) / 60
        let seconds = Int(timeInterval) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct YGOGameSettingsView: View {
    var body: some View {
        Text("Yu-Gi-Oh game settings")
    }
}

#Preview {
    YGOGameSetupView(tcgName: "Yu-Gi-Oh", gameManager: GameManager())
}
