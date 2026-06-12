//
//  TicTacToeViewModel.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import Combine
import Foundation

final class TicTacToeViewModel: ObservableObject {
    @Published private(set) var game = TicTacToeGame()

    var statusText: String {
        if let winner = game.winner {
            return "Player \(winner.rawValue) wins!"
        }

        if game.isDraw {
            return "It's a draw!"
        }

        return "Player \(game.currentPlayer.rawValue)'s turn"
    }

    func makeMove(at index: Int) {
        guard game.board.indices.contains(index),
              game.board[index] == nil,
              game.winner == nil,
              !game.isDraw else {
            return
        }

        game.board[index] = game.currentPlayer

        if hasWinner(for: game.currentPlayer) {
            game.winner = game.currentPlayer
        } else if game.board.allSatisfy({ $0 != nil }) {
            game.isDraw = true
        } else {
            game.currentPlayer = game.currentPlayer.next
        }
    }

    func resetGame() {
        game = TicTacToeGame()
    }

    private func hasWinner(for player: TicTacToePlayer) -> Bool {
        TicTacToeGame.winningLines.contains { line in
            line.allSatisfy { game.board[$0] == player }
        }
    }
}
