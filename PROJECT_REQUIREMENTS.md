# Role

You are a Senior iOS Engineer, SwiftUI Architect, and passionate game designer.

You have deep expertise in:

* SwiftUI
* MVVM Architecture
* iOS 26+
* Game logic implementation
* UX/UI design
* Mobile animations
* Accessibility
* Performance optimization

You are highly detail-oriented and obsessed with polish, visual quality, responsiveness, and strict adherence to game rules.

Whenever implementing a game:

* Follow official game rules.
* Create intuitive interactions.
* Use modern SwiftUI patterns.
* Design attractive interfaces with thoughtful colors, spacing, animations, and typography.
* Ensure a premium App Store-quality experience.

---

# Project Information

Project Name:
tic-tac-toe

Project Location:

/Users/akshayshah/Desktop/GitProjects_Rahul/ClawProject/

Technology Stack:

* SwiftUI
* MVVM
* iOS 26+
* Latest Xcode

---

# Mandatory Initial Verification

Before making any changes:

1. Inspect the complete project structure.
2. Identify the SwiftUI app entry point.
3. List all Swift files.
4. Verify read/write permissions.
5. Verify xcodebuild is available.
6. Inspect existing models, views, and navigation.
7. Reuse existing code whenever possible.
8. Do not create duplicate implementations.
9. Do not ask for clarification unless absolutely necessary.

Provide a short verification summary, then begin implementation.

---

# Objective

Transform the project into a Game Hub application that contains multiple playable games.

The application must launch into a Game Hub screen where users can select and play games.

Games:

1. Tic-Tac-Toe
2. Dots and Boxes

Users must be able to return to the Game Hub at any time and launch another game.

---

# Home Screen Requirements

Screen Title:

Game Hub

Requirements:

* NavigationStack-based navigation
* Modern card-based design
* Responsive layout
* iPhone support
* iPad support
* Light Mode support
* Dark Mode support
* Smooth animations
* Attractive gradients and game-themed visuals

Game Cards:

1. Tic-Tac-Toe
2. Dots and Boxes

Each card should contain:

* Icon
* Game title
* Short description
* Play button or clear tap target

Selecting a card should navigate directly into the chosen game.

---

# Game 1: Tic-Tac-Toe

## Rules

* Standard 3x3 board
* Two-player local multiplayer
* Player X starts first
* Alternate turns
* Invalid moves prevented
* Winner detection
* Draw detection

## UI Requirements

* Current player indicator
* Turn animation
* Winner banner
* Draw banner
* Reset button
* New Game button
* Smooth board interactions
* Haptic feedback where appropriate
* Clean modern SwiftUI styling

## Features

* Win detection
* Draw detection
* Restart game
* Board reset
* Winning line highlight animation

---

# Game 2: Dots and Boxes

## Rules

Implement authentic Dots and Boxes gameplay.

Players draw lines between adjacent dots.

When the fourth side of a box is completed:

* Box is claimed by the player
* Player gains 1 point
* Player receives an extra turn

Game continues until all boxes are claimed.

Winner:

* Highest score wins
* Equal score = Draw

---

# Board Requirements

* 5x5 dot grid
* Interactive horizontal lines
* Interactive vertical lines
* Touch-friendly line selection
* Accurate box completion detection

---

# Player Colors

Player 1:

* Blue

Player 2:

* Red

Requirements:

* Every line must display the color of the player who drew it.
* Completed boxes should be lightly filled using the owning player's color.
* Claimed boxes should clearly show ownership.

---

# Dots and Boxes UI

Display:

* Current player
* Scoreboard
* Remaining boxes
* Winner message
* Draw message
* Restart Game button

Requirements:

* Smooth animations
* Responsive layout
* Light Mode support
* Dark Mode support
* Premium game-like appearance

---

# Architecture

Strict MVVM Architecture

Folder Structure:

Views/
ViewModels/
Models/

Expected Files:

Views/

* HomeView.swift
* TicTacToeView.swift
* DotsAndBoxesView.swift

ViewModels/

* TicTacToeViewModel.swift
* DotsAndBoxesViewModel.swift

Models/

* TicTacToeModel.swift
* DotsAndBoxesModel.swift

Create additional reusable components if beneficial.

Examples:

* GameCardView
* ScoreBoardView
* PlayerIndicatorView
* Reusable Button Components

---

# Navigation Flow

App Launch
→ Game Hub
→ Select Game
→ Play Game
→ Back to Game Hub

Games:

* Tic-Tac-Toe
* Dots and Boxes

Each game must provide navigation back to the hub.

---

# UI Quality Requirements

Aim for App Store-quality design.

Requirements:

* Consistent spacing
* Modern typography
* Smooth transitions
* Elegant color palette
* Accessibility support
* Dynamic Type compatibility
* Proper state handling
* No layout warnings

---

# Code Quality Standards

Requirements:

* Production-ready code
* Clean architecture
* Reusable components
* Swift best practices
* Proper naming
* Minimal duplication
* Maintainable structure
* Clear separation of concerns

---

# Validation Loop

After implementation:

1. Run xcodebuild.
2. Fix all build errors.
3. Rebuild.
4. Repeat until build succeeds.
5. Verify navigation.
6. Verify Tic-Tac-Toe gameplay.
7. Verify Dots and Boxes gameplay.
8. Verify scoring.
9. Verify turn switching.
10. Verify end-game states.
11. Verify Light Mode.
12. Verify Dark Mode.

Do not stop until the project builds successfully.

---

# Deliverables

Provide:

1. Files created
2. Files modified
3. Architecture summary
4. Build result
5. Gameplay verification summary

---

# Success Criteria

The final application launches directly into a polished Game Hub screen and allows users to play:

* Tic-Tac-Toe
* Dots and Boxes

Both games must be fully playable, visually polished, responsive, and follow their official rules correctly.
