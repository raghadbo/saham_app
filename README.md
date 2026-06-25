# SAHAM App

A cross-platform mobile application for e-scooter services, built with Flutter. This project focuses on delivering a smooth UI/UX experience and follows **Clean Architecture** principles to ensure high scalability and maintainability.

## Project Structure
The project is organized using a Feature-based Clean Architecture approach inside the `lib/` directory:

* **`app/`**: Contains the introductory and welcome screens (Splash, Onboarding, Welcome).
* **`core/`**: Houses centralized configurations shared across the app (Constants, Network, Routing, Utils).
* **`features/`**: The core features of the application (Authentication, Home Map, Profile, Barcode, Packages). Each feature is divided into independent layers (`data`, `domain`, `presentation`) and utilizes the **BLoC** pattern for state management.

## Requirements & Build
* **Architecture & State Management:** Built utilizing Clean Architecture and the BLoC pattern.


## Note for Reviewers
* **Work in Progress:** Some core structures (such as the centralized `AppColors` file in `core/constants`) have been architecturally established and are scheduled to be fully integrated with the UI screens during the upcoming refactoring phases.