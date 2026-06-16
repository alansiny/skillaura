# SkillAura - InternMatch AI
[![Ask DeepWiki](https://devin.ai/assets/askdeepwiki.png)](https://deepwiki.com/alansiny/skillaura)

SkillAura is an intelligent, AI-powered career assistant designed to help students and professionals launch their careers. This Flutter application analyzes user profiles, provides personalized internship recommendations, identifies skill gaps, and offers AI-driven interview preparation tools.

## Core Features

-   **Dashboard Hub**: A central view showcasing your resume score, daily prep tasks, and recommended internships at a glance.
-   **AI Resume Analysis**: Upload your resume to receive an instant ATS (Applicant Tracking System) score and AI-powered suggestions for improvement.
-   **Smart Job Recommendations**: Get a curated feed of internships and jobs, each with a "match score" calculated based on your skills and profile.
-   **Skill Gap Analysis**: Visualize the gap between your current skills and the requirements for your target roles with an intuitive chart.
-   **Interview Prep Suite**:
    -   **Mock Interviews**: Engage in simulated interviews with an AI that provides real-time feedback and a final performance score.
    -   **English Practice**: Improve your professional communication with an AI grammar coach that corrects your sentences and suggests better phrasing.
    -   **Technical Q&A**: (Coming Soon) Sharpen your knowledge with topic-based quizzes on Data Structures, System Design, and more.
-   **Profile Management**: Easily manage your skills, connect your GitHub account to showcase your projects, and track your progress.

## Tech Stack & Architecture

This project is built using Flutter and follows the principles of **Clean Architecture** to ensure a scalable, testable, and maintainable codebase.

-   **Framework**: [Flutter](https://flutter.dev/)
-   **Architecture**: Clean Architecture (`domain`, `data`, `presentation` layers)
-   **Navigation**: [go_router](https://pub.dev/packages/go_router)
-   **UI & Styling**:
    -   [google_fonts](https://pub.dev/packages/google_fonts) for typography.
    -   [fl_chart](https://pub.dev/packages/fl_chart) for skill gap analysis charts.
    -   [percent_indicator](https://pub.dev/packages/percent_indicator) for resume score visualization.
-   **Data**: The app currently uses mock data, designed to be easily replaced with a live API backend (e.g., Python/FastAPI as outlined in the implementation plan).

## Project Structure

The project's directory structure is organized according to Clean Architecture principles:

```
lib/
├── core/         # Core utilities: theme, routing, constants
├── data/         # Data layer: mock data sources
├── domain/       # Domain layer: entities and abstract repositories
├── presentation/ # Presentation layer: UI screens, widgets, and state management
└── main.dart     # App entry point
```

## Getting Started

To run this project locally, follow these steps:

### Prerequisites

-   You must have the [Flutter SDK](https://flutter.dev/docs/get-started/install) installed on your machine.

### Installation & Setup

1.  **Clone the repository:**
    ```sh
    git clone https://github.com/alansiny/skillaura.git
    ```

2.  **Navigate to the project directory:**
    ```sh
    cd skillaura
    ```

3.  **Install dependencies:**
    ```sh
    flutter pub get
    ```

4.  **Run the application:**
    ```sh
    flutter run
    ```
    You can run the app on an Android emulator, iOS simulator, or a connected physical device.
