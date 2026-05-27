# Health App: Setup and Deployment Guide

This document provides step-by-step instructions on how to run and deploy the cross-platform health application.

## 🚀 Running the Application Locally

### 1. Start the Backend Service
The backend is built with Node.js and Express. It uses a local JSON file for data persistence.

```bash
cd backend
npm install
node server.js
```
The server will start on `http://localhost:3000`.

### 2. Run the Flutter Frontend
The frontend is a Flutter application that works on Android, iOS, and Web.

#### For Desktop/Web:
```bash
cd health_app
flutter run -d chrome
```

#### For Android (Emulator or Physical Device):

**Option A: Using Terminal (Simplified)**
1. **Ensure an emulator is running**:
   - Open terminal and run `flutter emulators --launch <emulator_id>` (if you know the ID).
2. Run:
```bash
cd health_app
flutter run
```

**Option B: Using Android Studio (Detailed)**
If you are unfamiliar with the Android Studio interface, follow these steps:
1. **Open the Project**:
   - Open Android Studio.
   - Click **Open** and navigate to the `/home/lowkeyfar/app/health_app` folder.
2. **Find the Device Manager**:
   - Look at the top-right corner of the window.
   - Click the **Phone icon** (Device Manager). A panel will open on the right.
   - You will see a list of virtual devices. Click the **Play (Launch)** button next to one.
3. **Select the Device**:
   - Once the emulator starts, look at the top toolbar (center-right).
   - There is a dropdown menu (it might say "No Devices" or "chrome").
   - Click it and select your running **Android Emulator**.
4. **Run the App**:
   - Click the **Green Triangle (Run)** button next to the device dropdown.
   - The "Run" tab will open at the bottom, showing the build progress.
   - The app will automatically launch on the emulator.

---

## 🌎 Global Deployment

### 1. Deploying the Backend
To make the app work globally, you need to host the backend server.
- **Platform Options**: Render, Railway, Heroku, or AWS EC2.
- **Database**: Currently, the app uses `data.json`. For production, it is recommended to migrate to a managed database like **MongoDB** or **PostgreSQL**.
- **Update API URL**: Once deployed, update the `baseUrl` in `health_app/lib/api_service.dart` to your hosted URL.

### 2. Deploying the Frontend
- **Web**: Run `flutter build web` and upload the `build/web` folder to Netlify, Vercel, or GitHub Pages.
- **Android**: Run `flutter build apk --release` to generate an installable APK.
- **iOS**: Run `flutter build ios` (requires macOS and Xcode).

---

## 🛠 Troubleshooting
- **API Connection Errors**: If running on a physical Android device, ensure it can access your laptop's local IP (e.g., `192.168.x.x`) instead of `localhost`. Update `api_service.dart` accordingly.
- **Flutter Dependencies**: If you encounter issues, run `flutter pub get` in the `health_app` directory.

---

## 🎨 Features Implemented
- **Glassmorphism UI**: Premium, modern aesthetic with real-time blur/frost effects.
- **Full Persistence**: All meals, workouts, and profiles are saved via the Node.js backend.
- **Cross-Platform**: Ready for Web, Android, and iOS from a single codebase.
