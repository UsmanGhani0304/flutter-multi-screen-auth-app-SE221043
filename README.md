# Flutter Multi-Screen Authentication App

**Student Name:** Usman Ghani  
**Roll Number:** SE221043

## Project Overview

This Flutter project implements a complete multi-screen mobile application with registration, login, session persistence, dashboard navigation, and subject detail pages. The code separates UI from validation and authentication logic using reusable validators, enums, models, and a controller layer.

## Features

- Registration form with real-time validation
- Email, password, empty field, gender, and confirm password validation
- Secure password rules: minimum 6 characters, uppercase letter, and special character
- Login screen with show/hide password toggle
- Remember Me checkbox with basic session persistence using `shared_preferences`
- Dashboard with user data, avatar placeholder, dynamic subject list, and logout
- Subject detail screen with header, banner placeholder, description, and schedule
- Enums for gender, authentication state, and subjects
- Clean folder structure with reusable widgets and controller/service logic

## Screenshots

### Registration Screen

![Registration Screen](screenshots/registration.svg)

### Login Screen

![Login Screen](screenshots/login.svg)

### Dashboard Screen

![Dashboard Screen](screenshots/dashboard.svg)

### Detail Screen

![Detail Screen](screenshots/detail.svg)

## How to Run

```bash
flutter pub get
flutter run
```

If platform folders are missing, run this once from the project root:

```bash
flutter create .
flutter pub get
flutter run
```
