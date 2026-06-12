//
//  DotsAndBoxesModel.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import SwiftUI

enum DotsAndBoxesPlayer: Int, CaseIterable {
    case playerOne = 1
    case playerTwo = 2

    var name: String {
        self == .playerOne ? "Player 1" : "Player 2"
    }

    var shortName: String {
        self == .playerOne ? "P1" : "P2"
    }

    var color: Color {
        self == .playerOne ? .blue : .red
    }

    var next: DotsAndBoxesPlayer {
        self == .playerOne ? .playerTwo : .playerOne
    }
}

enum DotsAndBoxesLineOrientation: Hashable {
    case horizontal
    case vertical
}

struct DotsAndBoxesLine: Hashable {
    let row: Int
    let column: Int
    let orientation: DotsAndBoxesLineOrientation
}

struct DotsAndBoxesBox: Hashable {
    let row: Int
    let column: Int
}

struct DotsAndBoxesGame {
    static let dotCount = 5
    static let boxCount = dotCount - 1

    var currentPlayer: DotsAndBoxesPlayer = .playerOne
    var selectedLines: Set<DotsAndBoxesLine> = []
    var lineOwners: [DotsAndBoxesLine: DotsAndBoxesPlayer] = [:]
    var claimedBoxes: [DotsAndBoxesBox: DotsAndBoxesPlayer] = [:]

    var totalBoxes: Int {
        Self.boxCount * Self.boxCount
    }

    var isComplete: Bool {
        claimedBoxes.count == totalBoxes
    }

    func score(for player: DotsAndBoxesPlayer) -> Int {
        claimedBoxes.values.filter { $0 == player }.count
    }
}
