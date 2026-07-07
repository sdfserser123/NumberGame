# NUMBER GAME

> **Project Status:** Completed

A fast-paced math puzzle game where you need to find and select groups of numbers that sum up to exactly 10 before the timer runs out!

---

## Gameplay Demo

![Game Screen 1](Screenshots/Screenshot%202026-07-07%20154344.png)  
![Game Screen 2](Screenshots/Screenshot%202026-07-07%20154644.png)  
![Game Screen 3](Screenshots/Screenshot%202026-07-07%20154712.png)
*Game Screen*

**Watch the full gameplay video here:** [![Watch on YouTube](https://img.shields.io/badge/YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/_sttaYBhf0k)

---

## Core Features

- **16x10 Number Grid:** Challenge your brain with a massive grid of 160 randomly generated numbers, testing your pattern recognition and quick math skills.
- **Dynamic Combo Scoring:** Points are awarded based on the number of tiles used to reach the sum of 10. The more numbers you pack into your rectangle, the higher your score!
  - *Example:* Standard pairs like `9+1`, `5+5`, or `6+4` yield fewer points than a 3-tile combo like `1+1+8`, while a 4-tile combo like `1+1+1+7` grants a massive score boost.
- **120-Second Countdown:** You have exactly 120 seconds to continuously clear the board and rack up as many points as possible.
- **Smart Matrix Solver (End-game Check):** The game runs a real-time background algorithm to check the remaining board. If no valid rectangle can sum up to 10, the game automatically detects the dead-end and ends the match early.
- **Hint System:** Stuck looking for a match? The game features an intelligent hint algorithm that scans the board to highlight a valid move for you.

---

## Tech Stack & Tools

- **Engine:** Godot 4.x
- **Languages:** C#, GDScript

---

## Controls

- `Left Mouse Click & Drag`: Draw a rectangle over adjacent numbers that add up to exactly 10. Release the mouse to confirm. If correct, the numbers will vanish and award you points.

---

## Installation & Setup

Follow these instructions to run and explore the project locally:

1. **Prerequisites:** Ensure you have **Godot Engine (v4.x)** installed (the .NET version is recommended if exploring the C# scripts).
2. **Clone the Repository:** Open your terminal and run the following command:
   ```bash
   git clone [https://github.com/sdfserser123/NumberGame](https://github.com/sdfserser123/NumberGame)```