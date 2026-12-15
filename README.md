# OutingApp
iOS App Development product

An iOS-first social outing and group coordination app built with **SwiftUI** and **SwiftData**. MeetApp streamlines planning group hangouts—from discovering spots and tracking live locations with friends to splitting expenses and preserving shared photo memories.

---

## Key Features

* **Outing Planner & Cards:** Create, customize, and RSVP to upcoming group outings with time, location, and itinerary details.
* **Live Friend Map:** Real-time location sharing during active outings using **MapKit** so everyone arrives smoothly.
* **Smart Bill Splitting:** Log shared group expenses and automatically calculate who owes whom at the end of the trip.
* **Shared Photo Memories:** A collaborative gallery tied to each outing where attendees can upload and revisit moments together.

---

## Tech Stack & Architecture

* **Language:** Swift 6
* **UI Framework:** SwiftUI (iOS 17+ / iOS 18+)
* **Local Persistence:** SwiftData
* **Mapping & Location:** MapKit & CoreLocation
* **Concurrency:** Swift Structured Concurrency (`async`/`await`)
* **Architecture:** Modular MVVM with local Swift Packages (`CoreModels`, `Networking`, `DesignSystem`) to keep feature boundaries clean and prevent `.xcodeproj` merge conflicts.

---

## Getting Started

### Prerequisites
* macOS Sonoma / Sequoia / Tahoe / Golden Gate (latest recommended)
* Xcode 16.0+
* iOS 17.0+ Simulator or physical device

## Team & Responsibilities

This project is built and maintained collaboratively by a 4-person engineering team:

| Developer | GitHub | Core Ownership |
| :--- | :--- | :--- |
| **Lakshya Singhal** | [@lakshya-singhal](https://github.com/lakshya-singhal) | **Data Models & Views:** SwiftData relational models, feature screens (Outing Cards, Live Map) & UI wiring |
| **Priyanshu Sharma** | [@priyanshu-sharma666](https://github.com/priyanshu-sharma666) | **Design System, Main Themes & Core UI:** Theme styling, reusable SwiftUI components, typography & color tokens |
| **Naitik Dhiman** | [@naitikdhimandev-cyber](https://github.com/naitikdhimandev-cyber) | **Networking & Auth:** API clients, authentication flows, session & token management |
| **Rayyan Ul Haq** | [@rayyanulhaq1](https://github.com/rayyanulhaq1) | **Data & Feature Integration, App Views:** Relational state management, Shared Moments implementation, view integration & testing |
