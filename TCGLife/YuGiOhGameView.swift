//
//  YuGiOhGameView.swift
//  TCGLife
//
//  Created by Jack Jones on 04/07/2025.
//

import SwiftUI

struct YuGiOhGameView: View {
    let tcgName: String
    @State var player1 = YuGiOhLifePoints(currentLife: 4000)
    @State var player2 = YuGiOhLifePoints(currentLife: 4000)
    @ObservedObject var gameManager: GameManager
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var body: some View {
        ZStack {
            Color(.systemGray).opacity(0.7).background().ignoresSafeArea(.all)
            if horizontalSizeClass == .compact && verticalSizeClass == .regular {
                VStack {
                    PlayerLifePoint(
                        playerName: gameManager.player1Name,
                        lifePoints: gameManager.player1LifePoints,
                        onNameChanged: { gameManager.player1Name = $0 },
                        onLifePointChange: { gameManager.adjustLifePoints(forPlayer1: true, by: $0) },
                        gameManager: gameManager
                    )
                    .rotationEffect(.degrees(180))
                    Divider()
                    YGOGameSetupView(tcgName: tcgName, gameManager: gameManager)
                    Divider()
                    PlayerLifePoint(
                        playerName: gameManager.player2Name,
                        lifePoints: gameManager.player2LifePoints,
                        onNameChanged: { gameManager.player2Name = $0 },
                        onLifePointChange: { gameManager.adjustLifePoints(forPlayer1: false, by: $0) },
                        gameManager: gameManager
                    )
                    .padding(4)
                }
            } else if  horizontalSizeClass == .compact && verticalSizeClass == .compact {
                
                HStack {
                    VStack {
                        YGOGameSetupView(tcgName: tcgName, gameManager: gameManager)
                        HStack {
                            PlayerLifePoint(
                                playerName: gameManager.player1Name,
                                lifePoints: gameManager.player1LifePoints,
                                onNameChanged: { gameManager.player1Name = $0 },
                                onLifePointChange: { gameManager.adjustLifePoints(forPlayer1: true, by: $0) },
                                gameManager: gameManager
                            )
                            .padding([.leading], 4)
                            
                            PlayerLifePoint(
                                playerName: gameManager.player2Name,
                                lifePoints: gameManager.player2LifePoints,
                                onNameChanged: { gameManager.player2Name = $0 },
                                onLifePointChange: { gameManager.adjustLifePoints(forPlayer1: false, by: $0) },
                                gameManager: gameManager
                            )
                            .padding([.trailing], 4)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .ignoresSafeArea(.all, edges: .bottom)
    }
}

struct PlayerLifePoint: View {
    let playerName: String
    let lifePoints: Int
    @State var isEditing = false
    let onNameChanged: (String) -> Void
    let onLifePointChange: (Int) -> Void
    @ObservedObject var gameManager: GameManager
    
    var body: some View {
        VStack() {
            HStack {
                if isEditing {
                    TextField("Player Name", text: Binding(
                        get: { playerName },
                        set: { onNameChanged($0) }
                    ))
                    .multilineTextAlignment(.center)
                    .background(Color(.systemGray4))
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                    
                } else {
                    Text(playerName)
                        .font(Font.custom("Audiowide-Regular", size: 13))
                        .bold()
                        .padding(3)
                }
                if !gameManager.isGameActive {
                    Button {
                        isEditing.toggle()
                    } label: {
                        if isEditing {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color.green)
                        } else {
                            Image(systemName: "pencil.circle.fill")
                                .foregroundStyle(Color.orange)
                        }
                    }
                } else {
                    Button {
                        
                    } label: {
                        Image(systemName: "pencil.circle.fill")
                            .foregroundStyle(Color.clear)
                    }
                }
            }
                HStack() {
                    VStack {
                        CustomLpBar(defaultLifePoints: gameManager.defaultLifePoints, lifePoints: lifePoints)
                    }
                    .frame(maxHeight: .infinity, alignment: .leading)
                }
            AddOrRemoveLp(lifePoints: lifePoints, onLifePointChange: onLifePointChange)
        }
        .padding(5)
    }
}

struct AddOrRemoveLp: View {
    let lifePoints: Int
    let lpRemoveAddX = [-1000, -100, -50, 50, 100, 1000]
    let onLifePointChange: (Int) -> Void

    
    var body: some View {
        HStack(alignment: .center, spacing: 1) {
            ForEach(lpRemoveAddX, id: \.self) { lp in
                Button {
                    withAnimation {
                        onLifePointChange(lp)
                    }
                } label: {
                    Text(lp < 0 ? "\(lp)" : "+\(lp)")
                    
                }
                .background(lp < 0 ? Color.red.opacity(0.8) : Color.green.opacity(0.8))
                .clipShape(.rect(cornerRadius: 6))
                .buttonStyle(.bordered)
                .foregroundStyle(.black)
            }
        }
    }
}


#Preview {
    YuGiOhGameView(tcgName: "Yu-Gi-Oh", gameManager: GameManager())
}
