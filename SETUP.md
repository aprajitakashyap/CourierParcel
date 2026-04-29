# Courier & Parcel Tracking System - Setup Guide

## 🎯 Project Overview

This is a comprehensive microservices architecture project demonstrating:
- Spring Boot microservices design patterns
- Real-time parcel tracking with GPS
- Distributed system concepts
- Event-driven architecture
- Role-based access control

## 📋 Prerequisites

Before starting, ensure you have:

### Software Requirements
- **Java 17 LTS** or higher
  ```bash
  java -version
  ```
- **Gradle 8.4+** (or use the included wrapper)
  ```bash
  gradle --version
  ```
- **MySQL 8.0**
  ```bash
  mysql --version
  ```
- **Git** (for version control)

### System Requirements
- **RAM**: Minimum 4GB (8GB recommended for all services)
- **Disk Space**: 2GB for all services and databases
- **Network**: All microservices run on localhost with different ports

## 🚀 Setup Steps

### Step 1: Clone/Download the Project

```bash
cd ~/Desktop
# Project already in CourierParcel directory
cd CourierParcel
```

### Step 2: Initialize Databases

This is the critical first step. The databases must be created before starting any services.

```bash
cd database-scripts

# Make the script executable (Unix/Mac)
chmod +x init-databases.sh

# Run the initialization script
bash init-databases.sh
```

**Expected Output:**
```
========================================
Initializing Courier Parcel Databases
========================================
Connecting to MySQL at localhost:3306...

Executing: 01_user_db.sql
✓ 01_user_db.sql completed successfully
Executing: 02_parcel_db.sql
✓ 02_parcel_db.sql completed successfully
[... more databases ...]
========================================
All databases initialized successfully!
========================================
```

### Troubleshooting Database Setup

If you get connection errors:

```bash
# Check if MySQL is running
mysql -u root -p

# If MySQL doesn't start:
# On Mac: brew services start mysql
# On Linux: sudo service mysql start / systemctl start mysql

# If password error occurs:
# Update the init-databases.sh script with correct credentials
```

### Step 3: Start Infrastructure Services

Infrastructure services must be started in this order. Open separate terminal windows:

#### Terminal 1: Start Eureka Server
```bash
cd eureka-server
chmod +x gradlew          # First time only
./gradlew bootRun

# Expected output:
# Tomcat started on port(s): 8761
# Eureka started successfully
```

Access Eureka Dashboard: http://localhost:8761

#### Terminal 2: Start Config Server
```bash
cd config-server
chmod +x gradlew          # First time only
./gradlew bootRun

# Expected output:
# Tomcat started on port(s): 8888
# Config server started successfully
```

#### Terminal 3: Start API Gateway
```bash
cd api-gateway
chmod +x gradlew          # First time only
./gradlew bootRun

# Expected output:
# Tomcat started on port(s): 8080
# API Gateway started successfully
```

### Step 4: Start Microservices

Once infrastructure is ready, start microservices. Open additional terminals:

#### Terminal 4: User Service
```bash
cd user-service
chmod +x gradlew          # First time only
./gradlew bootRun

# Expected output:
# Tomcat started on port(s): 8081
# USER-SERVICE registered with Eureka
```

#### Terminal 5: Parcel Service (to be created)
```bash
cd parcel-service
./gradlew bootRun
```

#### Terminal 6: Payment Service (to be created)
```bash
cd payment-service
./gradlew bootRun
```

#### Terminal 7: Tracking Service (to be created)
```bash
cd tracking-service
./gradlew bootRun
```

#### Terminal 8: Delivery Service (to be created)
```bash
cd delivery-service
./gradlew bootRun
```

#### Terminal 9: Notification Service (to be created)
```bash
cd notification-service
./gradlew bootRun
```

## ✅ Verification Checklist

After starting all services, verify:

- [ ] All 6 databases created
  ```bash
  mysql -u root -p -e "SHOW DATABASES;"
  ```

- [ ] Eureka Dashboard shows all services
  - URL: http://localhost:8761
  - Should see: USER-SERVICE, PARCEL-SERVICE, etc.

- [ ] API Gateway responding
  ```bash
  curl http://localhost:8080/actuator/health
  ```

- [ ] User Service working
  ```bash
  # Register a test user
  curl -X POST http://localhost:8080/api/auth/register \
    -H "Content-Type: application/json" \
    -d '{
      "name": "Test User",
      "email": "test@example.com",
      "password": "test123",
      "phoneNumber": "9876543210",
      "role": "CUSTOMER"
    }'
  ```

## 📝 Service Ports Reference

| Service | Port | Endpoint |
|---------|------|----------|
| API Gateway | 8080 | http://localhost:8080 |
| User Service | 8081 | http://localhost:8081 |
| Parcel Service | 8082 | http://localhost:8082 |
| Payment Service | 8083 | http://localhost:8083 |
| Tracking Service | 8084 | http://localhost:8084 |
| Delivery Service | 8085 | http://localhost:8085 |
| Notification Service | 8086 | http://localhost:8086 |
| Eureka Server | 8761 | http://localhost:8761 |
| Config Server | 8888 | http://localhost:8888 |
| MySQL | 3306 | localhost:3306 |

## 🧪 Testing the System

### 1. Test User Registration

```bash
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@test.com",
    "password": "password123",
    "phoneNumber": "9876543210",
    "role": "CUSTOMER"
  }'
```

### 2. Test User Login

```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@test.com",
    "password": "password123"
  }'
```

Save the returned JWT token for subsequent requests.

### 3. Test Getting User Info

```bash
curl -X GET http://localhost:8080/api/users/1 \
  -H "Authorization: Bearer <YOUR_JWT_TOKEN>"
```

## 🔧 Common Issues & Solutions

### Issue: Port already in use
```bash
# Find and kill process on port
# Mac/Linux:
lsof -i :8080
kill -9 <PID>

# Windows:
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Issue: MySQL connection refused
```bash
# Make sure MySQL is running
mysql -u root -p

# If error, start MySQL
# Mac: brew services start mysql
# Linux: sudo service mysql start
```

### Issue: Eureka shows "DOWN" status
- Wait 30-60 seconds for full health check
- Verify service logs for errors
- Check network connectivity

### Issue: Gradle build fails
```bash
# Clear Gradle cache
./gradlew clean --refresh-dependencies

# Then rebuild
./gradlew build
```

## 📚 Project Structure

```
CourierParcel/
├── user-service/
│   ├── build.gradle                 # Gradle configuration
│   ├── src/
│   │   └── main/
│   │       ├── java/com/courier/user/
│   │       │   ├── entity/          # JPA entities
│   │       │   ├── repository/      # Data access layer
│   │       │   ├── service/         # Business logic
│   │       │   ├── controller/      # REST endpoints
│   │       │   ├── dto/             # Data transfer objects
│   │       │   ├── security/        # JWT & Security
│   │       │   └── UserServiceApplication.java
│   │       └── resources/
│   │           └── application.yml  # Service configuration
│   ├── gradlew                      # Gradle wrapper
│   └── README.md
│
├── database-scripts/
│   ├── 01_user_db.sql
│   ├── 02_parcel_db.sql
│   ├── 03_payment_db.sql
│   ├── 04_tracking_db.sql
│   ├── 05_delivery_db.sql
│   ├── 06_notification_db.sql
│   ├── init-databases.sh
│   └── README.md
│
├── README.md                        # Main project README
├── SETUP.md                         # This file
└── (Other services coming soon)
```

## 📞 Next Steps

1. **User Service is ready** - Test it using the API examples above
2. **Build other services** - Use User Service as a template for other microservices
3. **Create Eureka/Config/Gateway** - Infrastructure services template
4. **Integrate services** - Set up inter-service communication

## 🎓 Learning Resources

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Cloud Documentation](https://spring.io/projects/spring-cloud)
- [Microservices Patterns](https://microservices.io/)
- [JWT Authentication](https://jwt.io/)

## ✨ Tips for Success

1. **Start infrastructure first** - Eureka → Config → Gateway → Services
2. **Monitor logs** - Keep terminal windows visible for debugging
3. **Use Eureka Dashboard** - Check service registration status
4. **Test incrementally** - Test each service after startup
5. **Keep databases clean** - Use init script to reset databases

---

**Happy coding! 🚀**

For questions or issues, refer to individual service README files.
