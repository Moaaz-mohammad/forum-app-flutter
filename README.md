# Forum App 📱💬

A full-stack Forum application built with Laravel API and Flutter mobile app.

---

## 🚀 Project Overview

This project is a simple forum system where users can:
- Register / Login
- Create posts
- Comment on posts
- Like posts
- View feed of posts

Backend is built with **Laravel API**, and frontend is built with **Flutter**.

---

## 🛠️ Tech Stack

### Backend
- Laravel (API)
- MySQL
- Laravel Sanctum (Authentication)

### Frontend
- Flutter
- Dart
- HTTP / Dio for API requests

---

## 📁 Project Structure
forum-app/

├── forum-api/ # Laravel Backend
└── forum-app/ # Flutter Mobile App

## 📱 Frontend Setup (Flutter)
- cd forum-app
- flutter pub get
- flutter run

🔐 Authentication
- Uses Laravel Sanctum
- Token-based authentication

## 📌 Features
- User Authentication (Register/Login)
- Create & Delete Posts
- Like Posts
- Comment System
- User Feed
- RESTful API


## 📡 API Endpoints
# -Auth
- POST /api/register
- POST /api/login
- POST /api/logout
  
### Posts
- GET    /api/feed
- POST   /api/feed/store
- DELETE /api/posts/{id}
  
### -Comments
- POST /api/feed/comments/{feed_id}
- GET  /api/feed/comments/{feed_id}
  
### Likes
- POST /api/feed/like/{id}

# 👨‍💻 Author
# Built by: MOAAZ MOHAMMED
