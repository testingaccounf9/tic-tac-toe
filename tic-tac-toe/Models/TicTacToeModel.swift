//
//  TicTacToeModel.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import SwiftUI

enum TicTacToePlayer: String, Equatable {
    case x = "X"
    case o = "O"

    var next: TicTacToePlayer {
        self == .x ? .o : .x
    }

    var color: Color {
        self == .x ? .blue : .orange
    }
}

struct TicTacToeGame {
    static let winningLines = [
        [0, 1, 2], [3, 4, 5], [6, 7, 8],
        [0, 3, 6], [1, 4, 7], [2, 5, 8],
        [0, 4, 8], [2, 4, 6]
    ]

    var board: [TicTacToePlayer?] = Array(repeating: nil, count: 9)
    var currentPlayer: TicTacToePlayer = .x
    var winner: TicTacToePlayer?
    var isDraw = false
}
