//
//  HomeView.swift
//  tic-tac-toe
//
//  Created by Rahul Chauhan on 10/06/26.
//

import SwiftUI

struct HomeView: View {
    fileprivate enum GameDestination: String, CaseIterable, Identifiable {
        case ticTacToe
        case dotsAndBoxes

        var id: String {
            rawValue
        }

        var title: String {
            switch self {
            case .ticTacToe:
                return "Tic-Tac-Toe"
            case .dotsAndBoxes:
                return "Dots and Boxes"
            }
        }

        var subtitle: String {
            switch self {
            case .ticTacToe:
                return "Classic 3x3 strategy for two players"
            case .dotsAndBoxes:
                return "Claim boxes on a 5x5 dot grid"
            }
        }

        var iconName: String {
            switch self {
            case .ticTacToe:
                return "xmark"
            case .dotsAndBoxes:
                return "square.grid.3x3"
            }
        }

        var tint: Color {
            switch self {
            case .ticTacToe:
                return .indigo
            case .dotsAndBoxes:
                return .teal
            }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(GameDestination.allCases) { game in
                        NavigationLink(value: game) {
                            GameCard(game: game)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Game Hub")
            .navigationDestination(for: GameDestination.self) { game in
                switch game {
                case .ticTacToe:
                    TicTacToeView()
                case .dotsAndBoxes:
                    DotsAndBoxesView()
                }
            }
        }
    }

    private var columns: [GridItem] {
        [GridItem(.adaptive(minimum: 260), spacing: 16)]
    }
}

private struct GameCard: View {
    let game: HomeView.GameDestination

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: game.iconName)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 58, height: 58)
                .background(game.tint, in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                Text(game.title)
                    .font(.title3.bold())
                    .foregroundStyle(.primary)

                Text(game.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 12)

            Image(systemName: "chevron.right")
                .font(.headline)
                .foregroundStyle(.tertiary)
        }
        .padding(18)
        .frame(maxWidth: .infinity, minHeight: 112)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color(.separator).opacity(0.35), lineWidth: 1)
        )
    }
}

#Preview {
    HomeView()
}
