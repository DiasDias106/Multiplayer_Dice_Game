<h1 align="center">🎲 Multiplayer Dice Game</h1>

<p align="center">
  <i>A turn-based iOS dice game built with Swift and UIKit for local multiplayer: roll, score, and crown a winner.</i>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white" alt="Swift"/>
  <img src="https://img.shields.io/badge/UIKit-iOS-000000?style=for-the-badge&logo=apple&logoColor=white" alt="UIKit"/>
  <img src="https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white" alt="Xcode"/>
</p>

---

## 📖 About

**Multiplayer Dice Game** is a pass-and-play iPhone game. Players take turns rolling a die across several rounds. Points add up automatically, and the final screen shows every player's score.

## 🎮 How to Play

1. **Setup screen**: enter the **number of players** and roll the dice to decide the game settings (number of dice and **number of rounds**).
2. **Game screen**: the current round and player are displayed. Each player taps **Play** to roll, and the result is added to their score.
3. Turns rotate through every player, round after round.
4. **Results screen**: after the last round, all players and their total points are listed. The highest score wins! 🏆

## ✨ Features

- 👥 Configurable number of players
- 🎲 Visual dice faces (custom 1–6 dice images)
- 🔁 Automatic turn and round management
- 🧮 Running score per player
- 🏁 Final results screen
- 💾 Game state passed between screens with `UserDefaults`

## 🚀 Getting Started

### Requirements
- macOS with **Xcode** (iOS SDK)

### Running the project
This repository contains the app's **source files, storyboards and assets** (the `.xcodeproj` file is not included). To run it:

1. Create a new **iOS App** project in Xcode (Interface: *Storyboard*, Language: *Swift*).
2. Replace the generated files with the contents of `jogo_dados_multiplayer/Final/Final/` (Swift files, `Base.lproj/`, `Assets.xcassets/`, `Info.plist`).
3. Build and run on the iOS Simulator or a device.

## 📁 Project Structure

```
jogo_dados_multiplayer/Final/Final/
├── ViewController.swift    # Setup screen: players, dice and rounds
├── ViewController2.swift   # Game screen: turns, rolls and scoring
├── ViewController3.swift   # Results screen
├── AppDelegate.swift / SceneDelegate.swift
├── Base.lproj/             # Main.storyboard and LaunchScreen.storyboard
└── Assets.xcassets/        # Dice images (dado1–dado6), app icon and colours
```

## 📜 License

Distributed under the terms of the [LICENSE](LICENSE) file in this repository.

---

<p align="center">Made by <a href="https://github.com/DiasDias106">Francisco Dias</a></p>
