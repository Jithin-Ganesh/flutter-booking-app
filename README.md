# Flutter Booking App

A Flutter application that recreates the provided Figma design and integrates mock API-backed flows using **JSON Server**.

---

## 📱 Features
- Splash screen → navigates to Login
- Login with email & password (validation, loading, error states)
- Forgot Password → mock POST request to `/passwordResets`
- Booking list → search, date filter, pull-to-refresh
- Booking details → view info, update booking status
- Settings → user info and logout
- Responsive design matching Figma

---

## 🧩 Tech Stack
- Flutter 3.x+
- Provider for state management
- Dio/HTTP for API calls
- JSON Server for mock backend
- Clean architecture (Repository → State → UI)

---

## 🚀 Setup Instructions

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Node.js](https://nodejs.org/en/download/) (for JSON Server)
- Git

---

### 1. Clone the Repository
```bash
git clone https://github.com/Jithin-Ganesh/flutter-booking-app.git
cd flutter-booking-app
