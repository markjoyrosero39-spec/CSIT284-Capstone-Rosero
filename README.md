# Intrams Scoreboard & Schedule

## Project Overview

The Intrams Scoreboard & Schedule is a Flutter-based mobile application designed to help students and school communities monitor basketball intramural activities.

The application provides an organized way to view basketball match schedules, scores, and team standings. It also includes an administrative panel for managing match information and updating scores.

## Project Objectives

The main objectives of this application are:

- To provide an accessible scoreboard for school intramural basketball games.
- To display upcoming and completed match schedules.
- To present team standings and match results.
- To provide administrative tools for managing match information.
- To create a user-friendly and organized mobile application.

## Developer Information

- **Student Name:** Mark Joy Rosero
- **Course:** Bachelor of Science in Information Technology (BSIT)
- **Section:** G01
- **Subject:** CSIT284 – Platform-based Development (Mobile)

## Features

1. **Home Screen** – Displays an overview of intramural basketball activities.
2. **Match Schedule** – Shows upcoming, live, and completed matches.
3. **Scoreboard** – Displays basketball match scores and results.
4. **Team Standings** – Shows team rankings, wins, losses, and points.
5. **Admin Panel** – Provides match management functionality.
6. **Score Management** – Allows administrators to update match scores.
7. **Match Management** – Supports adding, editing, and deleting matches.
8. **Dark and Light Mode** – Allows users to switch application themes.

## Technology Stack

- Flutter – Mobile application framework
- Dart – Programming language
- Material Design – User interface components
- Visual Studio Code – Development environment
- Git and GitHub – Version control and source code hosting

## Installation and Setup Instructions

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Flutter and Dart extensions

### Steps

1. Clone the repository:

   ```bash
   git clone https://github.com/markjoyrosero39-spec/CSIT284-Capstone-Rosero.git
   ```

2. Open the project folder:

   ```bash
   cd CSIT284-Capstone-Rosero
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

5. To run using Google Chrome:

   ```bash
   flutter run -d chrome
   ```

## Screenshots

<img width="1917" height="1021" alt="image" src="https://github.com/user-attachments/assets/7f7de95b-31b0-4d55-8d1b-26a10bf3af8b" />
<img width="1917" height="1028" alt="image" src="https://github.com/user-attachments/assets/40238d13-3105-4dfa-87ad-ae931e64a330" />
<img width="1917" height="1028" alt="image" src="https://github.com/user-attachments/assets/43c077aa-3f45-4eb9-85ae-d0219c9e9a61" />
<img width="1917" height="1030" alt="image" src="https://github.com/user-attachments/assets/57676f0d-ba4a-4e33-bebc-8cbb2be16c37" />
<img width="1892" height="1051" alt="image" src="https://github.com/user-attachments/assets/a0be41c6-c09c-46a2-9984-f1ce62351be2" />
<img width="622" height="1010" alt="image" src="https://github.com/user-attachments/assets/9abb78cb-7745-4590-b7ed-fc691df2d586" />
<img width="617" height="1012" alt="image" src="https://github.com/user-attachments/assets/0c4c2424-fb3b-48f8-a887-492a04b99104" />
<img width="618" height="1015" alt="image" src="https://github.com/user-attachments/assets/c157ca18-68c7-4055-b81b-4a8464d7167f" />
<img width="637" height="1018" alt="image" src="https://github.com/user-attachments/assets/39d37edd-3089-478b-a380-3980d2dea1e4" />


Recommended screenshots:

- Home Screen
- Schedule Screen
- Scoreboard Screen
- Standings Screen
- Admin Panel
- Dark Mode

Store your screenshots in the `screenshots/` folder.

## Application Architecture

The application follows a feature-based folder organization.

- `lib/core/` – Application configuration, constants, and themes.
- `lib/data/` – Application data models.
- `lib/features/` – Main application features, including Home, Schedule, Scoreboard, Standings, and Admin.
- `lib/widgets/` – Reusable user interface components.
- `lib/main.dart` – Application entry point.
- `lib/app.dart` – Main application configuration and navigation.

The application uses Flutter's StatefulWidget and setState for local interface state management.

## Known Limitations

- Match information currently uses sample data.
- Match updates are stored in application memory.
- Data persistence and online synchronization are not yet implemented.
- The application does not currently use a cloud database.

## Future Improvements

- Integrate Firebase for database storage.
- Implement real-time scoreboard updates.
- Add team and player management.
- Improve administrative authentication.
- Add push notifications for upcoming games.
- Provide more detailed tournament statistics.

## Repository

GitHub: https://github.com/markjoyrosero39-spec/CSIT284-Capstone-Rosero

---

**Project:** Intrams Scoreboard & Schedule

**Developed by:** Mark Joy Rosero

**CSIT284 – Platform-based Development (Mobile)**
