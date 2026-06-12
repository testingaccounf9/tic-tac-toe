//
//  TicTacToeView.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import SwiftUI

struct TicTacToeView: View {
    @StateObject private var viewModel = TicTacToeViewModel()

    var body: some View {
        VStack(spacing: 28) {
            PlayerTurnHeader(
                title: viewModel.statusText,
                color: viewModel.game.winner?.color ?? viewModel.game.currentPlayer.color
            )

            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3),
                spacing: 10
            ) {
                ForEach(viewModel.game.board.indices, id: \.self) { index in
                    Button {
                        withAnimation(.spring(response: 0.28, dampingFraction: 0.72)) {
                            viewModel.makeMove(at: index)
                        }
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color(.secondarySystemGroupedBackground))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                                        .stroke(Color(.separator).opacity(0.45), lineWidth: 1)
                                )

                            Text(viewModel.game.board[index]?.rawValue ?? "")
                                .font(.system(size: 58, weight: .heavy, design: .rounded))
                                .foregroundStyle(viewModel.game.board[index]?.color ?? .primary)
                                .scaleEffect(viewModel.game.board[index] == nil ? 0.7 : 1)
                        }
                        .aspectRatio(1, contentMode: .fit)
                    }
                    .buttonStyle(.plain)
                    .disabled(viewModel.game.board[index] != nil || viewModel.game.winner != nil || viewModel.game.isDraw)
                    .accessibilityLabel(accessibilityText(for: index))
                }
            }
            .frame(maxWidth: 460)

            ResetButton(title: "Reset Game", action: viewModel.resetGame)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Tic-Tac-Toe")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func accessibilityText(for index: Int) -> String {
        if let player = viewModel.game.board[index] {
            return "Square \(index + 1), Player \(player.rawValue)"
        }

        return "Square \(index + 1), Empty"
    }
}

#Preview {
    NavigationStack {
        TicTacToeView()
    }
}
