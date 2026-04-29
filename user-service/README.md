# User Service

A Spring Boot microservice for user authentication and management in the Courier & Parcel Tracking System.

## Features

- User registration (Customer, Agent, Admin)
- JWT-based authentication
- Role-based access control
- User profile management
- Agent management

## Build & Run

### Prerequisites
- Java 17 or higher
- Gradle
- MySQL 8.0
- Eureka Server running on port 8761

### Build
```bash
gradle clean build
```

### Run
```bash
gradle bootRun
```

The service will start on `http://localhost:8081`

## Configuration

Edit `src/main/resources/application.yml` to configure:
- Database connection (default: user_db on localhost:3307)
- JWT secret key (change in production)
- Eureka server URL

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login and get JWT token

### User Management
- `GET /api/users/{userId}` - Get user profile
- `PUT /api/users/{userId}` - Update user profile
- `DELETE /api/users/{userId}` - Delete user account
- `GET /api/users/agents/all` - Get all delivery agents
- `GET /api/users/all` - Get all users

## Database

Run the SQL script to initialize the database:
```bash
mysql -u root -p < database-scripts/user_db.sql
```

## Security

JWT tokens expire after 24 hours. Passwords are encrypted using BCrypt with strength 10.

## Service Discovery

Automatically registers with Eureka Server on startup.
