//
//  SharedGameViews.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import SwiftUI

struct PlayerTurnHeader: View {
    let title: String
    let color: Color

    var body: some View {
        Text(title)
            .font(.title3.weight(.bold))
            .foregroundStyle(color)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity, minHeight: 56)
            .padding(.horizontal, 18)
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(color.opacity(0.25), lineWidth: 1)
            )
    }
}

struct ResetButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: "arrow.counterclockwise")
                .font(.headline)
                .frame(maxWidth: 420)
                .padding()
        }
        .buttonStyle(.borderedProminent)
        .tint(.indigo)
    }
}
