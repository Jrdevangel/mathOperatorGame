# MathOperatorGame

MathOperatorGame is an educational mobile game designed to help children improve their arithmetic skills through fun and interactive gameplay.

## Project Structure

```text
MathOperatorGame/
├── README.md
├── MathOperatorGame.xcodeproj
└── MathOperatorGame/
    ├── Models/
    │   ├── Achievement.swift
    │   ├── AchievementManager.swift
    │   ├── Difficulty.swift
    │   ├── GameHistoryManager.swift
    │   ├── GameSession.swift
    │   ├── GameState.swift
    │   ├── MathOperation.swift
    │   ├── MathOperationFactory.swift
    │   ├── OperationType.swift
    │   ├── Player.swift
    │   └── SavedGameSession.swift
    │
    ├── ViewModels/
    │   ├── GameViewModel.swift
    │   └── PlayerViewModel.swift
    ├── Views/
    │   ├── WelcomeView.swift
    │   ├── LearningAreasView.swift
    │   ├── StatisticsView.swift
    │   ├── GameHistoryView.swift
    │   ├── GameHistoryRow.swift
    │   ├── AchievementsView.swift
    │   ├── AchievementRow.swift
    │   └── Arithmetic/
    │       ├── ArithmeticView.swift
    │       ├── GameView.swift
    │       └── ResultView.swift
    │
    ├── ContentView.swift
    └── MathOperatorGameApp.swift
```

## Features

Current playable arithmetic operations:

### Easy
* Addition
* Subtraction

### Medium
* Addition
* Subtraction
* Multiplication

## Technologies

### iOS

* Swift
* SwiftUI

### Android (planned)

* Kotlin
* Jetpack Compose

### Backend (planned)

Optional backend for online features:

* Java
* Spring Boot
* PostgreSQL

## Current Progress

Implemented:

* Welcome screen
* Navigation to learning areas
* Learning areas screen
* Arithmetic difficulty selection screen
* Playable arithmetic game screen
* Answer validation with user feedback
* Automatic question progression
* Dynamic question counter
* Game session state management with score tracking
* Dynamic difficulty progression based on player score
* Difficulty progression separated from operation availability
* Progressive operand scaling within each difficulty level
* Exact division generation
* Difficulty selection integrated into gameplay
* Easy arithmetic difficulty fully implemented and tested
* Medium arithmetic difficulty implemented
* Medium difficulty supporting addition, subtraction, and multiplication
* Medium difficulty arithmetic generation rules hardened
* Medium difficulty minimum operand constraints
* Medium difficulty multiplication operand scaling
* Simplified incorrect answer feedback

### Architecture

* MVVM architecture implemented
* GameViewModel responsible for gameplay state and game logic coordination
* PlayerViewModel responsible for shared player state and UserDefaults persistence
* Dependency injection between SwiftUI views and view models
* Reactive state management using the Observation framework
* GameViewModel separated from SwiftUI views
* Shared PlayerViewModel propagated through the application

### Player and Progression

* Player model implemented
* Global player statistics tracking
* Best score tracking per difficulty
* Global accuracy calculation
* Player session registration
* Automatic player statistics registration after completed games
* Automatic player loading at application startup
* Automatic player saving after completed games
* Player level system foundation
* Experience system foundation

### Gameplay

* MathOperation model
* OperationType enum
* Automatic answer calculation logic
* Random math operation generation
* GameSession model implemented for game state management, statistics tracking, accuracy calculation, and streak management
* GameState enum implemented for controlling game lifecycle states
* Game session completion detection with question limits
* Static game configuration for maximum question count

### Results and Navigation

* ResultView implemented for displaying final game statistics
* Final score summary
* Selected difficulty displayed on the result screen
* Accuracy percentage display
* Correct answers summary
* Best streak statistics display
* Play Again functionality implemented
* Back to Menu functionality implemented
* NavigationStack-based game flow
* Result screen dismissal returning to difficulty selection

### Statistics and Achievements

* StatisticsView implemented
* Statistics screen integrated into the main navigation
* Achievement model implemented
* AchievementManager implemented
* Achievement evaluation system
* Achievements integrated into the statistics screen
* Achievement status visualization
* Reusable AchievementRow SwiftUI component
* Dedicated AchievementsView screen
* Achievement progress tracking model
* Goal-based achievement structure
* Numerical achievement progress display
* Achievement progress visualization using ProgressView

### Game History

* SavedGameSession model implemented
* Game history architecture foundation
* GameHistoryManager implemented
* Persistent game history management
* Automatic game history loading
* Automatic game history saving
* Automatic game session registration after completed games
* Shared GameHistoryManager integration
* GameHistoryView implemented
* Reusable GameHistoryRow SwiftUI component
* Game history integrated into the statistics screen
* Navigation from StatisticsView to GameHistoryView
## Planned

* Android version

## Project Status

The project follows an MVVM architecture separating data models, application state, business logic coordination, and SwiftUI presentation views.

GameViewModel manages the active game session and coordinates gameplay logic.

PlayerViewModel manages shared player state and UserDefaults persistence across the application.

SwiftUI views receive their dependencies through initializer-based dependency injection, allowing shared state to remain consistent across navigation flows.
