//
//  ButtonStyle.swift
//  TCGLife
//
//  Created by Jack Jones on 20/07/2025.
//
import SwiftUI

struct Edit: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(EdgeInsets(top: 7, leading: 10, bottom: 7, trailing: 10))
            .background(Color.orange)
            .clipShape(.rect(cornerRadius: 6))
            .buttonStyle(.bordered)
            .foregroundStyle(configuration.isPressed ? .white.opacity(0.2) : .white)
    }
}

struct Start: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(EdgeInsets(top: 7, leading: 10, bottom: 7, trailing: 10))
            .background(Color.blue)
            .clipShape(.rect(cornerRadius: 6))
            .buttonStyle(.bordered)
            .foregroundStyle(configuration.isPressed ? .white.opacity(0.2) : .white)
    }
}

struct End: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(EdgeInsets(top: 7, leading: 10, bottom: 7, trailing: 10))
            .background(Color.red)
            .clipShape(.rect(cornerRadius: 6))
            .buttonStyle(.bordered)
            .foregroundStyle(configuration.isPressed ? .white.opacity(0.2) : .white)
    }
}

extension ButtonStyle where Self == Edit {
    static var edit: Self { Self() }
}
extension ButtonStyle where Self == Start {
    static var start: Self { Self() }
}
extension ButtonStyle where Self == End {
    static var end: Self { Self() }
}
