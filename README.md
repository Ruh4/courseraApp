# calmemer
SE221029-Ruhab A.Rahim-8B
App works offline too

# Flutter Application Development – Offline Support & State Management Upgrade

## Branch Name

`feature/offline-cache-and-state-manangement`

## Tools and Packages Used

### Framework

* Flutter
* Dart

### Packages

* provider (^6.1.2)
* hive (^2.2.3)
* hive_flutter (^1.1.0)
* http (^1.1.0)

---

## Architecture Used

The project follows a clean architecture using Repository Pattern.

```text
UI (Screens)
      ↓
Provider (State Management)
      ↓
Repository
      ↓
API Service
      ↓
Hive Local Storage
```

### Layer Responsibilities

#### UI Layer

* Displays data to users
* Handles navigation and user interaction

#### Provider Layer

* Manages application state
* Handles loading, success, error, and empty states

#### Repository Layer

* Decides whether data should come from API or local storage
* Acts as a single source of truth

#### Service Layer

* Handles HTTP requests only
* Performs CRUD operations

#### Hive Storage

* Stores course data locally
* Provides offline access when internet is unavailable

---

## Features Implemented

### Authentication Module

* Signup Screen
* Login Screen
* Form Validation

### Dashboard Module

* Subject Listing
* Navigation to Detail Screen
* Navigation to API Course Screen

### CRUD Operations

* GET Courses
* ADD Course
* UPDATE Course
* DELETE Course

### State Management

* Provider Implementation
* Loading State
* Error State
* Empty State

### Offline Support

* Hive Local Storage
* Cache API Responses
* Load Cached Data Offline

### Additional Features

* Pull-to-Refresh
* Repository Pattern
* Clean Separation of Concerns

---

## Offline Storage Approach

When internet is available:

1. Courses are fetched from the API.
2. Retrieved data is stored in Hive cache.
3. UI displays live API data.

When internet is unavailable:

1. API request fails.
2. Repository reads cached courses from Hive.
3. Cached data is displayed to the user.

This ensures the application remains functional even without an internet connection.

---

## State Management Approach

Provider is used for state management.

The provider manages:

* Loading State
* Success State
* Error State
* Empty State

This keeps business logic separate from the UI and improves maintainability.

SignUpSreen
<img width="598" height="800" alt="Screenshot 2026-05-11 194244" src="https://github.com/user-attachments/assets/58e69c4d-c5e1-4a88-b24f-b2093e140064" />

LoginScreen
<img width="626" height="879" alt="Screenshot 2026-05-11 194129" src="https://github.com/user-attachments/assets/a5fa5951-347a-4610-ba80-31fd53d51b8a" />

DashboardScreen
<img width="610" height="881" alt="Screenshot 2026-05-11 194137" src="https://github.com/user-attachments/assets/cefe70be-4505-4666-93ec-84ad2ea75c42" />

DetailScreen
<img width="616" height="885" alt="Screenshot 2026-05-11 194153" src="https://github.com/user-attachments/assets/b0cf83df-e1d5-4790-ac69-9990074ac862" />
<img width="618" height="883" alt="Screenshot 2026-05-11 194209" src="https://github.com/user-attachments/assets/57beef2b-1548-4dd1-8c7a-4d22b814a17a" />
<img width="612" height="887" alt="Screenshot 2026-05-11 194201" src="https://github.com/user-attachments/assets/06c5ad7c-5a21-4347-9072-550c92116fdf" />

## Conclusion

This project demonstrates CRUD API integration, offline data persistence using Hive, state management using Provider, and implementation of Repository Pattern for a scalable Flutter application architecture.



