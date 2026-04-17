# SocialApp — Flutter + Spring Boot

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)
![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Redis](https://img.shields.io/badge/Redis-DC382D?style=for-the-badge&logo=redis&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)

**A modern full-stack social community mobile app — connect, share & chat in real-time**


![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Java](https://img.shields.io/badge/Java-21-orange.svg)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2-brightgreen.svg)

</div>


---

##  Overview

SocialApp is a comprehensive **full-stack social community application** designed for modern mobile users. Built with **Flutter** for cross-platform mobile delivery (Android & iOS) and powered by a robust **Java Spring Boot** backend, it demonstrates production-grade concepts including JWT authentication, real-time WebSocket chat, RESTful APIs, Redis caching, and cloud media storage.

---

##  Features

###  Authentication & Security
- ✅ **JWT Authentication** — Secure stateless login with token refresh
- ✅ **Spring Security** — Hardened backend with role-based access control
- ✅ **Password Hashing** — BCrypt encryption for user credentials
- ✅ **Protected Routes** — Auth-guarded API endpoints & Flutter screens
- ✅ **Logout Functionality** — Clean token invalidation

###  Mobile Frontend (Flutter)
- ✅ **Cross-Platform** — Single codebase for Android & iOS
- ✅ **Reactive State** — Riverpod 2 for predictable state management
- ✅ **Declarative Routing** — GoRouter for clean navigation
- ✅ **HTTP Client** — Dio with JWT interceptors for auto-auth
- ✅ **Light/Dark Theme** — Adaptive Material 3 design
- ✅ **Splash Screen** — Smooth app launch experience

### Backend API (Spring Boot)
- ✅ **RESTful APIs** — Clean `/api/v1/*` endpoints
- ✅ **PostgreSQL Persistence** — Reliable relational storage
- ✅ **Redis Caching** — Fast session & data caching
- ✅ **WebSocket + STOMP** — Real-time chat infrastructure
- ✅ **DTO Layer** — Clean separation of API contracts

### DevOps & Deployment
- ✅ **Dockerized Stack** — One-command spin-up with Docker Compose
- ✅ **AWS S3 Integration** — Cloud media storage ready
- ✅ **Firebase FCM** — Push notification scaffolding

---
##  Tech Stack

<div align="center">

[![My Skills](https://skillicons.dev/icons?i=flutter,dart,java,spring,postgres,redis,docker,aws,firebase,maven,git,github&theme=dark)](https://skillicons.dev)

</div>

<table>
<tr>
<td width="50%">

### 📱 Frontend (Mobile)

<p>
<img src="https://skillicons.dev/icons?i=flutter" width="40" height="40" alt="Flutter"/>
<img src="https://skillicons.dev/icons?i=dart" width="40" height="40" alt="Dart"/>
</p>

- **Flutter 3** — Cross-platform UI toolkit
- **Dart** — Application language
- **Riverpod 2** — State management
- **GoRouter** — Declarative routing
- **Dio** — HTTP client + interceptors

</td>
<td width="50%">

### ☕ Backend (Server)

<p>
<img src="https://skillicons.dev/icons?i=java" width="40" height="40" alt="Java"/>
<img src="https://skillicons.dev/icons?i=spring" width="40" height="40" alt="Spring Boot"/>
<img src="https://skillicons.dev/icons?i=postgres" width="40" height="40" alt="PostgreSQL"/>
<img src="https://skillicons.dev/icons?i=redis" width="40" height="40" alt="Redis"/>
</p>

- **Java 21** — Modern JVM language
- **Spring Boot 3.2** — Application framework
- **Spring Security + JWT (JJWT)** — Auth
- **PostgreSQL 16** — Relational database
- **Redis 7** — Cache & sessions
- **WebSocket + STOMP** — Real-time chat

</td>
</tr>
<tr>
<td width="50%">

### ☁️ Cloud & Services

<p>
<img src="https://skillicons.dev/icons?i=aws" width="40" height="40" alt="AWS"/>
<img src="https://skillicons.dev/icons?i=firebase" width="40" height="40" alt="Firebase"/>
</p>

- **AWS S3** — Media file storage
- **Firebase FCM** — Push notifications

</td>
<td width="50%">

### 🐳 DevOps

<p>
<img src="https://skillicons.dev/icons?i=docker" width="40" height="40" alt="Docker"/>
<img src="https://skillicons.dev/icons?i=maven" width="40" height="40" alt="Maven"/>
<img src="https://skillicons.dev/icons?i=git" width="40" height="40" alt="Git"/>
<img src="https://skillicons.dev/icons?i=github" width="40" height="40" alt="GitHub"/>
</p>

- **Docker & Docker Compose** — Containers
- **Maven 3.9+** — Build tool
- **Git & GitHub** — Version control

</td>
</tr>
</table>


---

## 📁 Project Structure

```
social_app/
│
├── flutter_app/                        # 📱 Flutter mobile frontend
│   ├── lib/
│   │   ├── main.dart                   # App entry point
│   │   ├── config/
│   │   │   ├── router.dart             # GoRouter navigation
│   │   │   └── theme.dart              # App theme (light/dark)
│   │   ├── screens/
│   │   │   ├── splash/                 # Splash screen
│   │   │   ├── auth/                   # Login & Register
│   │   │   ├── home/                   # Feed + bottom nav
│   │   │   ├── profile/                # User profile
│   │   │   └── chat/                   # Real-time chat
│   │   ├── providers/
│   │   │   └── auth_provider.dart      # Riverpod auth state
│   │   ├── services/
│   │   │   ├── api_service.dart        # Dio HTTP client
│   │   │   └── auth_service.dart       # Login/register/logout
│   │   ├── models/                     # Data models
│   │   └── widgets/                    # Reusable UI components
│   └── pubspec.yaml                    # Flutter dependencies
│
├── springboot_app/                     # ☕ Java Spring Boot backend
│   ├── src/main/java/com/socialapp/
│   │   ├── SocialAppApplication.java   # Main entry
│   │   ├── controller/
│   │   │   └── AuthController.java     # Auth endpoints
│   │   ├── service/
│   │   │   └── AuthService.java        # Auth business logic
│   │   ├── repository/
│   │   │   ├── UserRepository.java
│   │   │   └── PostRepository.java
│   │   ├── model/
│   │   │   ├── User.java
│   │   │   ├── Post.java
│   │   │   └── Comment.java
│   │   ├── dto/
│   │   │   ├── AuthRequest.java
│   │   │   ├── RegisterRequest.java
│   │   │   ├── AuthResponse.java
│   │   │   └── UserDto.java
│   │   ├── security/
│   │   │   ├── JwtTokenProvider.java
│   │   │   ├── JwtAuthenticationFilter.java
│   │   │   └── CustomUserDetailsService.java
│   │   └── config/
│   │       ├── SecurityConfig.java
│   │       └── WebSocketConfig.java
│   ├── src/main/resources/
│   │   └── application.yml             # App configuration
│   ├── Dockerfile                      # Backend container
│   └── pom.xml                         # Maven dependencies
│
├── docker-compose.yml                  # 🐳 Postgres + Redis + Backend
├── .env.example                        # Environment template
├── .gitignore                          # Git ignore file
└── README.md                           # This file
```

---

## ⚙️ Prerequisites

- 📦 **Flutter SDK** `>= 3.0`
- ☕ **Java 21** (JDK)
- 🔧 **Maven** `3.9+`
- 🐳 **Docker** & **Docker Compose**
- 📱 **Android Studio** / **Xcode** (for emulators / devices)




---

## Contributing

### How to Contribute

1. **Fork the repository**
   ```bash
   git clone https://github.com/alphonsasooter/social_app.git
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Make your changes**
   - Write clean, commented code
   - Follow existing code style (Dart & Java conventions)
   - Test thoroughly on both Android & iOS

4. **Commit your changes**
   ```bash
   git commit -m "Add amazing feature"
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/amazing-feature
   ```

6. **Open a Pull Request**
   - Describe your changes clearly
   - Reference any related issues
   - Wait for review

___

## 👤 Author

**Your Name**

- 🌐 GitHub: [alphonsasooter](https://github.com/yourusername)
- 📧 Email: alphonsasooter@gmail.com 

---

<div align="center">

### ⭐ Show Your Support

If you find this project helpful, please give it a ⭐!

<p align="center">

<img src="https://img.shields.io/github/stars/alphonsasooter/flutteruse?label=STARS&style=for-the-badge"/>
<img src="https://img.shields.io/github/forks/alphonsasooter/flutteruse?label=FORKS&style=for-the-badge"/>
<img src="https://img.shields.io/github/watchers/alphonsasooter/flutteruse?label=WATCHERS&style=for-the-badge"/>

</p>

</div>

___

<p align="center">
  Built with ❤️ using Flutter, Spring Boot, PostgreSQL & Redis
</p>

<p align="center">
  Made in 2026
</p>

---

<div align="center">

![Made with Flutter](https://img.shields.io/badge/Made%20with-Flutter-02569B?style=for-the-badge&logo=flutter)
![Powered by Spring Boot](https://img.shields.io/badge/Powered%20by-Spring%20Boot-6DB33F?style=for-the-badge&logo=springboot)
![Database PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-316192?style=for-the-badge&logo=postgresql)

</div>
