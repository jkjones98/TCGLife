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
            TextField("\(8000)", text: $lifePoints )
                .keyboardType(.numbersAndPunctuation)
                .disabled(gameManager.isGameActive)
            Text("Choose colour theme")
            Button("Save") {
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                if let newLifePoints = Int(self.lifePoints) {
                    self.changeStartLifePoints(newLifePoints)
                } else {
                    print("Entered value is incorrect")
                }
            }
            .buttonStyle(.borderedProminent)
            .padding()
            .disabled(gameManager.isGameActive)
            
        }
    }
}

#Preview {
    SettingsView(lifePoints: "8000", changeStartLifePoints: { _ in 4000 }, gameManager: GameManager())
}
