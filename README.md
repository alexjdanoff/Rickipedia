<img width="1536" height="511" alt="Image" src="https://github.com/user-attachments/assets/ec7e8652-f681-4d13-a192-76960329bdd1" />

# Rickipedia App

Rickipedia is an iOS application built with **SwiftUI** and structured around **Clean Architecture** principles, following the **MVVM + Coordinator** pattern.
It consumes the **Rick and Morty API** and demonstrates modern iOS development practices.


## 📱 Features

- Characters list with infinite scrolling and prefetching
- Character details with status, species, gender, origin and location
- Search and filtering by species
- Image caching for smooth scrolling and offline-first behavior
- Localization (English & Spanish)
- Dark / Light theme support with custom design system


## 🏗 Architecture

- **Clean Architecture** layers:
    - **Domain** → Business logic (use cases, entities)
    - **Data** → Repository, API layer, caching
    - **Presentation** → SwiftUI views, view models, UI components
    - **Core** → Cross-cutting concerns (Theme, Extensions, Storage, Utilities)
- **MVVM + Coordinator** pattern for navigation abstraction
- **Dependency Injection** with a lightweight **DIContainer**
## 🔧 Tech Stack

- **SwiftUI** for UI
- **Async/Await** for modern concurrency
- **URLSession** networking wrapped in a local SPM package (Networking)
- **SPM** for dependency management and modularity
- **Unit Tests (XCTest)** covering use cases, repository, and view models
- **Local cache** layer with JSON encoding/decoding
- **Localization** via NSLocalizedString
## 🚀 Requirements

- iOS 16+
- Xcode 16+
- Swift 6

## Screenshots - English / Light Theme

<img width="1536" height="804" alt="Image" src="https://github.com/user-attachments/assets/2cd4fb23-4db8-4cb9-972d-b66690826460" />

## Screenshots - Spanish / Dark Theme

<img width="1536" height="804" alt="Image" src="https://github.com/user-attachments/assets/aca58cf5-2ac4-4397-9bd5-11b1f47a53a1" />
