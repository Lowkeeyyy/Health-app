# Modern Health & Fitness Tracker

A comprehensive, cross-platform health tracking solution featuring a modern **Glassmorphism UI**, a lightweight Node.js backend, and multi-device support.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![NodeJS](https://img.shields.io/badge/node.js-6DA55F?style=for-the-badge&logo=node.js&logoColor=white)
![Express.js](https://img.shields.io/badge/express.js-%23404d59.svg?style=for-the-badge&logo=express&logoColor=white)

---

## 🚀 Overview

This project is a full-stack health application designed to help users track their daily calorie intake, workouts, and personal health metrics. It combines a high-performance Flutter frontend with a scalable Node.js backend, offering a seamless user experience across Web, Android, and iOS.

### Key Features
- **✨ Premium UI/UX:** Stunning Glassmorphism design with real-time blur effects and interactive progress visualizations.
- **📊 Real-time Analytics:** Track monthly calorie consumption against personalized targets with dynamic goal estimation.
- **🍽️ Meal & Activity Logging:** Easily log meals and workouts with instant updates and local persistence.
- **👤 Profile Management:** Customize user stats (weight, height, age) to calculate accurate health metrics.
- **☁️ Sync-Ready:** Architecture built for cloud synchronization with a centralized Node.js API.

---

## 🛠️ Tech Stack

### Frontend
- **Framework:** [Flutter](https://flutter.dev/) (Dart)
- **State Management:** Provider
- **Networking:** HTTP with custom API service layer
- **Architecture:** MVVM (Model-View-ViewModel) pattern

### Backend
- **Runtime:** [Node.js](https://nodejs.org/)
- **Framework:** [Express.js](https://expressjs.com/)
- **Data Persistence:** File-based JSON (Initial Stage) / Ready for MongoDB/PostgreSQL migration
- **Middleware:** CORS, Body-Parser

---

## 📂 Project Structure

```text
├── backend/                # Node.js Express server
│   ├── server.js           # Main application entry point
│   ├── data.json           # Local data persistence
│   └── package.json        # Backend dependencies
├── health_app/             # Flutter mobile/web application
│   ├── lib/                # Dart source code
│   │   ├── main.dart       # App entry point
│   │   ├── api_service.dart# Backend communication
│   │   ├── models.dart     # Data structures
│   │   └── widgets.dart    # Reusable UI components
│   └── pubspec.yaml        # Flutter dependencies
└── walkthrough.md          # Detailed setup & deployment guide
```

---

## 🚦 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.12.0+)
- [Node.js](https://nodejs.org/) (v16.0.0+)
- [Android Studio](https://developer.android.com/studio) or [Xcode](https://developer.apple.com/xcode/) (for mobile emulation)

### Installation

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd app
   ```

2. **Setup the Backend:**
   ```bash
   cd backend
   npm install
   node server.js
   ```

3. **Setup the Frontend:**
   ```bash
   cd ../health_app
   flutter pub get
   flutter run
   ```

---

## 🗺️ Roadmap & Future Enhancements
- [ ] **Database Migration:** Transition from `data.json` to MongoDB for better scalability.
- [ ] **Authentication:** Implement JWT-based user login and registration.
- [ ] **Health API Integration:** Sync with Google Fit and Apple HealthKit.
- [ ] **AI Insights:** Generate personalized workout recommendations based on user history.
- [ ] **Dark/Light Mode:** Full theme customization.

---

## 📄 License
This project is licensed under the ISC License - see the LICENSE file for details.

---
*Developed as a modern solution for personal health management.*
