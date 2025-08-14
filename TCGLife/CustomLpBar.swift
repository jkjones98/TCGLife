//
//  CustomLpBar.swift
//  TCGLife
//
//  Created by Jack Jones on 20/07/2025.
//

import SwiftUI

struct CustomLpBar: View {
    let defaultLifePoints: Int
    let lifePoints: Int
    @State private var containerHeight: CGFloat = 0
    @State private var maxHeight: CGFloat = 0
    
    var body: some View {
        VStack() {
            ZStack(alignment: .bottomTrailing) {
                GeometryReader { geo in
                    Rectangle()
                        .foregroundStyle(.clear)
                        .onAppear {
                            containerHeight = geo.size.height
                            
                            maxHeight = min((containerHeight / CGFloat(defaultLifePoints) * CGFloat(lifePoints)), containerHeight)
                        }
                        .onChange(of: defaultLifePoints) {
                            containerHeight = geo.size.height
                            
                            maxHeight = min((containerHeight / CGFloat(defaultLifePoints) * CGFloat(lifePoints)), containerHeight)
                        }
                }
                RoundedRectangle(cornerRadius: 5)
                    .opacity(0.5)
                ZStack {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(lifePoints == (8000/4) ? Color.red.opacity(0.8) : Color.green.opacity(0.85))
                }
                .padding(1)
                .onChange(of: lifePoints) {
                    withAnimation(.linear(duration: 0.5)) {
                        maxHeight = min((containerHeight / CGFloat(defaultLifePoints) * CGFloat(lifePoints)), containerHeight)
                    }
                    // Make contentTransition animate more?
                    // Make it go down in increments of the total damage i.e.
                    // 10-20% of the damage each tick
                    // The below will do it for every
                    // Maybe wrap in if to check if newValue is greater than old value?
                }
                .frame(maxHeight: maxHeight)
                
                VStack {
                    Text("\(lifePoints)")
                        .contentTransition(.numericText())
                        .padding(40)
                        .font(Font.custom("Audiowide-Regular", size: 70))
                        .foregroundStyle(.white)
                        .aspectRatio(contentMode: .fill)
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                        .frame(width: 280)
                        .frame(maxHeight: .infinity)
                        .monospaced()
                }
            }
            .animation(.default, value: lifePoints)
            .frame(maxWidth: 70)
        }
    }
}

#Preview {
    CustomLpBar(defaultLifePoints: 8000, lifePoints: 8000)
}
