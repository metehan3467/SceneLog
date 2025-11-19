# 🎬 SceneLog

**Your personal movie discovery and tracking companion.**

SceneLog is a modern and intuitive iOS application that allows users to explore movies, track favorites, view detailed film information, and create a personalized watch experience. Built using a clean and scalable MVVM architecture with Firebase, TMDB API, and CoreData integration.

---

## ✨ Features

### 🔍 Movie Discovery
- Browse trending and popular movies
- Search any movie using the TMDB API
- Real-time search suggestions

### ⭐ Favorites
- Save movies locally using **CoreData**
- Favorites persist across app launches

### 🎥 Movie Detail Page
- High-quality posters
- Ratings, release date, overview

### 🧑‍💻 Authentication
- Google Sign-In with Firebase Authentication
- Automatically fetches display name & email

### ☁️ Cloud Services
- Firebase Firestore data storage
- Secure backend infrastructure

---

## 🏗 Architecture (MVVM)

- **Models:** Movie, User, Post
- **ViewModels:** Business logic, data handling, transformations
- **Services:**
  - TMDBService (API)
  - FirebaseService (Auth + Firestore)
  - FavoritesManager (CoreData)
- **Views:** UIKit + Storyboards

---

## 🛠 Technologies Used

- Swift 5
- UIKit
- MVVM
- CoreData
- Firebase Authentication
- Firebase Firestore
- TMDB API
- URLSession
- AutoLayout
- XCTest (Unit Testing)

---

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/metehan3467/SceneLog.git
cd SceneLog
```

### 2. Install Dependencies
No external dependency manager is required. Make sure the following files are added:
- `GoogleService-Info.plist`
- TMDB API key inside `Constants.swift`

### 3. Open the project
```bash
open SceneLog.xcodeproj
```

### 4. Run the project
Select any iOS simulator → press `Cmd + R`

---

## 🔐 Environment Setup

Create a `Constants.swift` file:

```swift
struct Constants {
    struct TMDB {
        static let apiKey = "YOUR_API_KEY"
        static let baseURL = "https://api.themoviedb.org/3"
    }
}
```

Place your `GoogleService-Info.plist` inside the Resources folder.

---

## 🧪 Unit Tests

SceneLog includes unit tests for:
- AuthViewModelTests
- SearchViewModelTests
- MovieDetailViewModelTests
- FeedViewModelTests
- PostViewModelTests
- FavoritesManagerTests

Run tests using:
```bash
Cmd + U
```

---

📸 Screenshots
<p align="center">
  <img src="Screenshots/feed.png" width="250" alt="Feed Screen" />
  <img src="Screenshots/search.png" width="250" alt="Search Screen" />
  <img src="Screenshots/movie-detail.png" width="250" alt="Movie Detail" />
</p>
<p align="center">
  <img src="Screenshots/favorites.png" width="250" alt="Favorites" />
  <img src="Screenshots/add-post.png" width="250" alt="Add Post" />
  <img src="Screenshots/profile.png" width="250" alt="Profile" />
</p>


---

## 📋 Requirements

- iOS 14.0+
- Xcode 13.0+
- Swift 5.0+
- Active TMDB API account
- Firebase project with Authentication and Firestore enabled

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/metehan3467/SceneLog/issues).

---

## 📄 License

This project is developed by **Metehan Gündüz** for educational and portfolio purposes.

All rights reserved.

---

## 👨‍💻 Author

**Metehan Gündüz**  
iOS Developer & CTIS Student

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue)](https://www.linkedin.com/in/metehan-gündüz)
[![GitHub](https://img.shields.io/badge/GitHub-Follow-black)](https://github.com/metehan3467)

---

## 🙏 Acknowledgments

- [TMDB API](https://www.themoviedb.org/documentation/api) for movie data
- [Firebase](https://firebase.google.com/) for backend services
- iOS development community for inspiration and support
