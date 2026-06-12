//
//  DotsAndBoxesView.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import SwiftUI

struct DotsAndBoxesView: View {
    @StateObject private var viewModel = DotsAndBoxesViewModel()

    var body: some View {
        VStack(spacing: 22) {
            PlayerTurnHeader(title: viewModel.statusText, color: viewModel.game.currentPlayer.color)

            ScoreBoard(playerOneScore: viewModel.playerOneScore, playerTwoScore: viewModel.playerTwoScore)

            DotsAndBoxesBoard(viewModel: viewModel)
                .frame(maxWidth: 560)

            ResetButton(title: "Restart Game", action: viewModel.restartGame)
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Dots and Boxes")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct DotsAndBoxesBoard: View {
    @ObservedObject var viewModel: DotsAndBoxesViewModel

    private let dotCount = DotsAndBoxesGame.dotCount
    private let boxCount = DotsAndBoxesGame.boxCount

    var body: some View {
        GeometryReader { proxy in
            let spacing = proxy.size.width / CGFloat(dotCount - 1)

            ZStack(alignment: .topLeading) {
                ForEach(0..<boxCount, id: \.self) { row in
                    ForEach(0..<boxCount, id: \.self) { column in
                        boxView(row: row, column: column, spacing: spacing)
                    }
                }

                ForEach(0..<dotCount, id: \.self) { row in
                    ForEach(0..<boxCount, id: \.self) { column in
                        lineButton(
                            DotsAndBoxesLine(row: row, column: column, orientation: .horizontal),
                            width: spacing,
                            height: 28,
                            x: CGFloat(column) * spacing,
                            y: CGFloat(row) * spacing - 14
                        )
                    }
                }

                ForEach(0..<boxCount, id: \.self) { row in
                    ForEach(0..<dotCount, id: \.self) { column in
                        lineButton(
                            DotsAndBoxesLine(row: row, column: column, orientation: .vertical),
                            width: 28,
                            height: spacing,
                            x: CGFloat(column) * spacing - 14,
                            y: CGFloat(row) * spacing
                        )
                    }
                }

                ForEach(0..<dotCount, id: \.self) { row in
                    ForEach(0..<dotCount, id: \.self) { column in
                        Circle()
                            .fill(Color.primary)
                            .frame(width: 14, height: 14)
                            .position(x: CGFloat(column) * spacing, y: CGFloat(row) * spacing)
                            .accessibilityHidden(true)
                    }
                }
            }
            .padding(7)
            .frame(width: proxy.size.width, height: proxy.size.width)
        }
        .aspectRatio(1, contentMode: .fit)
        .padding(18)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color(.separator).opacity(0.35), lineWidth: 1)
        )
    }

    private func boxView(row: Int, column: Int, spacing: CGFloat) -> some View {
        let box = DotsAndBoxesBox(row: row, column: column)
        let owner = viewModel.owner(of: box)

        return RoundedRectangle(cornerRadius: 10, style: .continuous)
            .fill((owner?.color ?? Color.clear).opacity(owner == nil ? 0 : 0.2))
            .overlay {
                if let owner {
                    Text(owner.shortName)
                        .font(.headline.bold())
                        .foregroundStyle(owner.color)
                }
            }
            .frame(width: max(spacing - 16, 1), height: max(spacing - 16, 1))
            .position(x: CGFloat(column) * spacing + spacing / 2, y: CGFloat(row) * spacing + spacing / 2)
            .animation(.easeInOut(duration: 0.2), value: owner?.rawValue)
    }

    private func lineButton(
        _ line: DotsAndBoxesLine,
        width: CGFloat,
        height: CGFloat,
        x: CGFloat,
        y: CGFloat
    ) -> some View {
        let isSelected = viewModel.isLineSelected(line)
        let selectedColor = viewModel.owner(of: line)?.color ?? Color.primary

        return Button {
            withAnimation(.spring(response: 0.25, dampingFraction: 0.82)) {
                viewModel.selectLine(line)
            }
        } label: {
            Capsule()
                .fill(isSelected ? selectedColor : Color.secondary.opacity(0.22))
                .frame(
                    width: line.orientation == .horizontal ? max(width - 18, 1) : 8,
                    height: line.orientation == .horizontal ? 8 : max(height - 18, 1)
                )
                .frame(width: width, height: height)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(isSelected || viewModel.game.isComplete)
        .position(x: x + width / 2, y: y + height / 2)
        .accessibilityLabel(line.orientation == .horizontal ? "Horizontal line" : "Vertical line")
    }
}

private struct ScoreBoard: View {
    let playerOneScore: Int
    let playerTwoScore: Int

    var body: some View {
        HStack(spacing: 12) {
            ScorePill(title: "Player 1", score: playerOneScore, color: .blue)
            ScorePill(title: "Player 2", score: playerTwoScore, color: .red)
        }
    }
}

private struct ScorePill: View {
    let title: String
    let score: Int
    let color: Color

    var body: some View {
        HStack {
            Circle()
                .fill(color)
                .frame(width: 10, height: 10)

            Text(title)
                .font(.subheadline.weight(.semibold))

            Spacer(minLength: 8)

            Text("\(score)")
                .font(.headline.bold())
                .monospacedDigit()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        DotsAndBoxesView()
    }
}
