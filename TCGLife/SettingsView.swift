//
//  SettingsView.swift
//  TCGLife
//
//  Created by Jack Jones on 29/06/2025.
//

import SwiftUI

struct SettingsView: View {
    @State var lifePoints: String
    @State var changeStartLifePoints: (Int) -> Void
    @ObservedObject var gameManager: GameManager
    
    var body: some View {
        
        VStack {
            Form {
                VStack {
                    LabeledContent("Choose starting LP:") {
            
                    }
                    HStack {
                        Spacer()
                        LifePointButtons(gameManager: gameManager)
                        Spacer()
                    }
                }
                
                VStack {
                    LabeledContent("Choose colour theme:") {
                        
                    }
                    HStack {
                        Spacer()
                        Button("Dark"){
                            
                        }
                        .background(.gray)
                        .clipShape(.rect(cornerRadius: 15))
                        .buttonStyle(.bordered)
                        .foregroundStyle(Color.white)
                        
                        Button("Light") {
                            
                        }
                        .background(Color.green)
                        .clipShape(.rect(cornerRadius: 15))
                        .buttonStyle(.bordered)
                        .foregroundStyle(Color.black)
                        Spacer()
                    }
                }
            }
        }
    }
}

struct LifePointButtons: View {
    private let defaultLifePointOptions = [8000, 4000, 2000]
    @ObservedObject var gameManager: GameManager
    var body: some View {
        HStack {
            ForEach(defaultLifePointOptions, id: \.self) { defaultLp in
                Button {
                    gameManager.changeDefaultLifePoints(newDefault: defaultLp)
                } label: {
                    Text("\(defaultLp)")
                }
                .background(defaultLp == 8000 ? Color.green : defaultLp == 2000 ? Color.red : Color.orange)
                .clipShape(.rect(cornerRadius: 15))
                .buttonStyle(.bordered)
                .foregroundStyle(Color.black)
                .disabled(gameManager.isGameActive)
            }
        }
    }
}

#Preview {
    SettingsView(lifePoints: "8000", changeStartLifePoints: { _ in 4000 }, gameManager: GameManager())
}
