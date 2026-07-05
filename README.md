# Satu Ayat Sehari Frontend

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)
![Dart](https://img.shields.io/badge/Dart-3.x-blue)
![Android](https://img.shields.io/badge/Android-Mobile-green)
![SQLite](https://img.shields.io/badge/SQLite-Local%20Storage-blue)
![Firebase](https://img.shields.io/badge/Firebase-FCM-yellow)

Flutter frontend for the **Satu Ayat Sehari** devotional application.

This application consumes the Laravel REST API, stores favorite verses locally using SQLite, and receives daily push notifications through Firebase Cloud Messaging (FCM).

---

## Overview

**Satu Ayat Sehari** is a devotional application designed around a simple principle:

> **One day. One Bible verse. One reflection.**

The application provides a clean and distraction-free reading experience by delivering one Bible verse and one reflection each day.

This version is the second generation of the project. Unlike the original version that communicated directly with Supabase, the application now consumes a dedicated Laravel REST API backend, providing better scalability, maintainability, and long-term flexibility.

The frontend is responsible for:

- Displaying daily Bible verses
- Viewing devotion archives
- Managing favorite verses locally
- Registering devices for push notifications
- Receiving Firebase Cloud Messaging notifications
- Communicating with the Laravel backend

---

## Tech Stack

- Flutter 3
- Dart
- SQLite
- Firebase Cloud Messaging (FCM)
- Laravel REST API

---

## Features

- Daily Bible verse and reflection
- Archive by date
- Favorite verses (SQLite)
- Device registration
- Push notifications
- Clean and lightweight interface
- Unit tests

---

## Project Structure

```
lib/
├── constants/
├── models/
├── screens/
├── services/
└── main.dart

test/
├── models/
└── services/
```

---

## System Architecture

```
Flutter Application
        │
        ▼
REST API
        │
        ▼
Laravel Backend
        │
        ▼
MySQL Database
        │
        ▼
Firebase Cloud Messaging
        │
        ▼
Android Device
```

---

## Application Flow

```
User opens application
        │
        ▼
Request today's devotion
        │
        ▼
Laravel REST API
        │
        ▼
Return Bible verse & reflection
        │
        ▼
Display on device
```

Daily notification flow:

```
Laravel Scheduler
        │
        ▼
Queue Job
        │
        ▼
Firebase Cloud Messaging
        │
        ▼
Flutter Application
```

---

## Installation

Clone the repository.

```bash
git clone https://github.com/thomasandrianto/satu-ayat-sehari-frontend.git
```

Install dependencies.

```bash
flutter pub get
```

Configure the backend API endpoint inside:

```
lib/constants/api_url.dart
```

Download Firebase configuration from your Firebase project and place it at:

```
android/app/google-services.json
```

Run the application.

```bash
flutter run
```

---

## Firebase Configuration

This project uses Firebase Cloud Messaging (FCM) for daily devotional notifications.

Required configuration:

```
android/app/google-services.json
```

> **Important**
>
> Never commit your Firebase configuration file or Android signing keys into the repository.

---

## Testing

Run all unit tests.

```bash
flutter test
```

---

## Companion Project

Laravel Backend API:

https://github.com/thomasandrianto/satu-ayat-sehari-backend

Google Play:

https://play.google.com/store/apps/details?id=net.thomas.app_satu_ayat

---

## Future Improvements

- Material You support
- Dark mode
- Offline devotion caching
- Search favorite verses
- iOS release
- Tablet optimization

---

## License

This project was developed as a personal learning project and portfolio application.
