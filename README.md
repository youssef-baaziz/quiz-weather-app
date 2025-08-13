# Quiz & Weather App

A simple Flutter application that combines a fun quiz game with a real-time weather checker.

## Features

- **Quiz Game**:  
  - Multiple-choice questions on math and football.
  - Instant feedback and score summary.
  - Restart option to play again.

- **Weather Checker**:  
  - Search for current weather by city name.
  - Displays temperature, weather description, and icon.
  - Handles loading and error states gracefully.

- **Theme Support**:  
  - Light, dark, and system theme modes.

## Screenshots

| Quiz - Correct Answer (Dark)           | Quiz - Correct Answer (Light)             | Quiz - Incorrect Answer                  | Quiz - Final Score                       | Weather - Light Theme                    | Weather - Dark Theme                     |
|----------------------------------------|-------------------------------------------|------------------------------------------|------------------------------------------|------------------------------------------|------------------------------------------|
| ![Correct Answer Dark](screens/answer-correct-dark.png) | ![Correct Answer Light](screens/answer-correct-light.png) | ![Incorrect Answer](screens/answer-incorrect.png) | ![Final Score](screens/final-note.png) | ![Weather Light](screens/weather-light.png) | ![Weather Dark](screens/weather-dark.png) |

## Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- An API key from [OpenWeatherMap](https://openweathermap.org/api)

### Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/youssef-baaziz/quiz_weather_app.git
   cd quiz_weather_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure API Key:**
   - Create a `.env` file in the project root:
     ```
     OPENWEATHER_API_KEY=your_api_key_here
     ```
   - Replace `your_api_key_here` with your actual OpenWeatherMap API key.

4. **Run the app:**
   ```bash
   flutter run
   ```

## Project Structure

- `lib/main.dart` - App entry point, theme, and navigation.
- `lib/quiz.dart` - Quiz game logic and UI.
- `lib/weather.dart` - Weather search and display.
- `lib/question.dart` - Data models for quiz questions and answers.
- `lib/score.dart` - Score summary and feedback UI.

## Dependencies

- [flutter_dotenv](https://pub.dev/packages/flutter_dotenv) - For environment variable management.
- [http](https://pub.dev/packages/http) - For making HTTP requests.

