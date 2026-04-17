# SocialApp — Flutter + Spring Boot

A full-stack social community mobile app with Flutter (Android/iOS) frontend and Java Spring Boot backend.

---

## Project Structure

```
social_app/
├── flutter_app/                  # Flutter mobile frontend
│   ├── lib/
│   │   ├── main.dart             # App entry point
│   │   ├── config/
│   │   │   ├── router.dart       # GoRouter navigation
│   │   │   └── theme.dart        # App theme (light/dark)
│   │   ├── screens/
│   │   │   ├── splash/           # Splash screen
│   │   │   ├── auth/             # Login & Register
│   │   │   ├── home/             # Feed + bottom nav
│   │   │   ├── profile/          # User profile
│   │   │   └── chat/             # Real-time chat
│   │   ├── providers/
│   │   │   └── auth_provider.dart  # Riverpod auth state
│   │   ├── services/
│   │   │   ├── api_service.dart    # Dio HTTP client + interceptors
│   │   │   └── auth_service.dart   # Login/register/logout
│   │   ├── models/               # Data models
│   │   └── widgets/              # Reusable UI components
│   └── pubspec.yaml
│
├── springboot_app/               # Java Spring Boot backend
│   ├── src/main/java/com/socialapp/
│   │   ├── SocialAppApplication.java
│   │   ├── controller/
│   │   │   └── AuthController.java
│   │   ├── service/
│   │   │   └── AuthService.java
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
│   │   └── application.yml
│   ├── Dockerfile
│   └── pom.xml
│
└── docker-compose.yml            # PostgreSQL + Redis + Backend
```

---

## Tech Stack

| Layer              | Technology                        |
|--------------------|-----------------------------------|
| Mobile Frontend    | Flutter 3 (Dart)                  |
| State Management   | Riverpod 2                        |
| Navigation         | GoRouter                          |
| HTTP Client        | Dio + JWT interceptor              |
| Backend            | Java 21 + Spring Boot 3.2         |
| Auth               | JWT (JJWT) + Spring Security      |
| Database           | PostgreSQL 16                     |
| Cache / Sessions   | Redis 7                           |
| Real-time Chat     | Spring WebSocket + STOMP          |
| Push Notifications | Firebase Cloud Messaging (FCM)    |
| File Storage       | AWS S3                            |
| Containerization   | Docker + Docker Compose           |

---

## Prerequisites

- Flutter SDK >= 3.0
- Java 21 (JDK)
- Maven 3.9+
- Docker & Docker Compose
- Android Studio / Xcode (for running Flutter)

---

## Quick Start

### 1. Start Backend Infrastructure
```bash
# From project root
docker-compose up -d postgres redis

# Then run Spring Boot
cd springboot_app
mvn spring-boot:run
```

### 2. Run Flutter App
```bash
cd flutter_app
flutter pub get
flutter run
```

### 3. Run Everything with Docker
```bash
docker-compose up --build
```

---

## API Endpoints

### Auth
| Method | Endpoint              | Description         | Auth Required |
|--------|-----------------------|---------------------|---------------|
| POST   | /api/v1/auth/register | Create account      | No            |
| POST   | /api/v1/auth/login    | Sign in             | No            |
| POST   | /api/v1/auth/refresh  | Refresh JWT token   | No            |
| POST   | /api/v1/auth/logout   | Sign out            | Yes           |

### Users (to implement next)
| Method | Endpoint                       | Description           |
|--------|--------------------------------|-----------------------|
| GET    | /api/v1/users/:id              | Get user profile      |
| PUT    | /api/v1/users/me               | Update own profile    |
| POST   | /api/v1/users/:id/follow       | Follow a user         |
| DELETE | /api/v1/users/:id/follow       | Unfollow a user       |

### Posts (to implement next)
| Method | Endpoint                       | Description           |
|--------|--------------------------------|-----------------------|
| GET    | /api/v1/feed                   | Get user feed         |
| POST   | /api/v1/posts                  | Create a post         |
| POST   | /api/v1/posts/:id/like         | Like a post           |
| POST   | /api/v1/posts/:id/comments     | Comment on a post     |

---

## Environment Variables

Create a `.env` file or set these in your environment:

```env
DB_USERNAME=postgres
DB_PASSWORD=password
REDIS_HOST=localhost
REDIS_PORT=6379
JWT_SECRET=your-very-long-secret-key-minimum-256-bits
S3_BUCKET=your-s3-bucket-name
AWS_REGION=ap-south-1
AWS_ACCESS_KEY=your-access-key
AWS_SECRET_KEY=your-secret-key
```

---

## Next Steps

1. **Feed & Posts** — implement post creation, feed API, like/comment
2. **Real-time Chat** — wire up WebSocket on Flutter + Spring
3. **User Profile** — avatar upload to S3, follow/unfollow
4. **Push Notifications** — integrate Firebase FCM
5. **Search** — user and post discovery
6. **Media Upload** — image/video posts via S3
