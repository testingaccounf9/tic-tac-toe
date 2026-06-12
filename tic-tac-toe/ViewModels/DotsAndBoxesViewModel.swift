//
//  DotsAndBoxesViewModel.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import Combine
import Foundation

final class DotsAndBoxesViewModel: ObservableObject {
    @Published private(set) var game = DotsAndBoxesGame()

    var playerOneScore: Int {
        game.score(for: .playerOne)
    }

    var playerTwoScore: Int {
        game.score(for: .playerTwo)
    }

    var statusText: String {
        guard game.isComplete else {
            return "\(game.currentPlayer.name)'s turn"
        }

        if playerOneScore == playerTwoScore {
            return "Game ended in a draw"
        }

        return playerOneScore > playerTwoScore ? "Player 1 wins!" : "Player 2 wins!"
    }

    func isLineSelected(_ line: DotsAndBoxesLine) -> Bool {
        game.selectedLines.contains(line)
    }

    func owner(of box: DotsAndBoxesBox) -> DotsAndBoxesPlayer? {
        game.claimedBoxes[box]
    }

    func owner(of line: DotsAndBoxesLine) -> DotsAndBoxesPlayer? {
        game.lineOwners[line]
    }

    func selectLine(_ line: DotsAndBoxesLine) {
        guard !game.isComplete, !game.selectedLines.contains(line) else {
            return
        }

        game.selectedLines.insert(line)
        game.lineOwners[line] = game.currentPlayer
        let completedBoxes = boxesCompleted(by: line)

        if completedBoxes.isEmpty {
            game.currentPlayer = game.currentPlayer.next
        } else {
            for box in completedBoxes {
                game.claimedBoxes[box] = game.currentPlayer
            }
        }
    }

    func restartGame() {
        game = DotsAndBoxesGame()
    }

    private func boxesCompleted(by line: DotsAndBoxesLine) -> [DotsAndBoxesBox] {
        adjacentBoxes(to: line).filter { box in
            game.claimedBoxes[box] == nil && isBoxComplete(box)
        }
    }

    private func adjacentBoxes(to line: DotsAndBoxesLine) -> [DotsAndBoxesBox] {
        switch line.orientation {
        case .horizontal:
            return [
                DotsAndBoxesBox(row: line.row - 1, column: line.column),
                DotsAndBoxesBox(row: line.row, column: line.column)
            ].filter(isValidBox)
        case .vertical:
            return [
                DotsAndBoxesBox(row: line.row, column: line.column - 1),
                DotsAndBoxesBox(row: line.row, column: line.column)
            ].filter(isValidBox)
        }
    }

    private func isValidBox(_ box: DotsAndBoxesBox) -> Bool {
        (0..<DotsAndBoxesGame.boxCount).contains(box.row)
            && (0..<DotsAndBoxesGame.boxCount).contains(box.column)
    }

    private func isBoxComplete(_ box: DotsAndBoxesBox) -> Bool {
        let top = DotsAndBoxesLine(row: box.row, column: box.column, orientation: .horizontal)
        let bottom = DotsAndBoxesLine(row: box.row + 1, column: box.column, orientation: .horizontal)
        let left = DotsAndBoxesLine(row: box.row, column: box.column, orientation: .vertical)
        let right = DotsAndBoxesLine(row: box.row, column: box.column + 1, orientation: .vertical)

        return [top, bottom, left, right].allSatisfy { game.selectedLines.contains($0) }
    }
}
