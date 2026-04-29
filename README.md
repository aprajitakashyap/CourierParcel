# Courier & Parcel Tracking System - Microservices Architecture

A production-grade distributed backend system built with Spring Boot that enables customers to send parcels, track shipments in real-time, and allows logistics staff to manage delivery operations efficiently.

## 🏗️ Project Structure

```
CourierParcel/
├── user-service/              # User authentication and management
├── parcel-service/            # Parcel booking and lifecycle
├── payment-service/           # Payment processing
├── tracking-service/          # Real-time tracking with GPS
├── delivery-service/          # Delivery agent management
├── notification-service/      # Email/SMS notifications
├── eureka-server/             # Service discovery
├── config-server/             # Centralized configuration
├── api-gateway/               # Single entry point
└── database-scripts/          # Database initialization
```

## 🚀 Quick Start

### Prerequisites
- Java 17+
- Gradle 8.4+
- MySQL 8.0
- Docker & Docker Compose (optional)

### Step 1: Initialize Databases

```bash
cd database-scripts
# Using bash
bash init-databases.sh

# Or manually
mysql -u root -p < 01_user_db.sql
mysql -u root -p < 02_parcel_db.sql
# ... (repeat for all 6 scripts)
```

### Step 2: Start Infrastructure Services

```bash
# Start Eureka Server (Service Discovery)
cd eureka-server
gradle bootRun

# In another terminal, Start Config Server
cd config-server
gradle bootRun

# In another terminal, Start API Gateway
cd api-gateway
gradle bootRun
```

### Step 3: Start Microservices

```bash
# Each in a separate terminal
cd user-service && gradle bootRun
cd parcel-service && gradle bootRun
cd payment-service && gradle bootRun
cd tracking-service && gradle bootRun
cd delivery-service && gradle bootRun
cd notification-service && gradle bootRun
```

## 📋 API Endpoints

All APIs are accessible through the API Gateway at `http://localhost:8080`

### Authentication
```bash
# Register
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "phoneNumber": "9876543210",
    "role": "CUSTOMER"
  }'

# Login
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### User Management
```bash
# Get user profile
curl -X GET http://localhost:8080/api/users/1 \
  -H "Authorization: Bearer <token>"

# Get all delivery agents
curl -X GET http://localhost:8080/api/users/agents/all \
  -H "Authorization: Bearer <token>"
```

### Parcel Booking
```bash
# Create parcel booking
curl -X POST http://localhost:8080/api/parcels \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "senderName": "John Doe",
    "senderAddress": "123 Main St, Delhi",
    "senderPhone": "9876543210",
    "receiverName": "Jane Smith",
    "receiverAddress": "456 Park Ave, Mumbai",
    "receiverPhone": "9876543211",
    "weight": 2.5,
    "dimensions": "30x20x15",
    "serviceType": "EXPRESS"
  }'

# Track parcel
curl -X GET http://localhost:8080/api/tracking/TRK-20260411-12345 \
  -H "Authorization: Bearer <token>"
```

## 🏗️ Architecture Overview

### Microservices Pattern
- **Database Per Service**: Each service owns its database
- **Service Discovery**: Netflix Eureka for dynamic service registration
- **API Gateway**: Spring Cloud Gateway for request routing and JWT validation
- **Inter-Service Communication**: OpenFeign for synchronous calls
- **Asynchronous Messaging**: RabbitMQ/Kafka for event-driven communication
- **Circuit Breaker**: Resilience4j for fault tolerance
- **Configuration Management**: Spring Cloud Config for distributed configuration

### Technology Stack
| Component | Technology | Version |
|-----------|-----------|---------|
| Framework | Spring Boot | 3.2.x |
| Language | Java | 17 LTS |
| Build Tool | Gradle | 8.4+ |
| Service Discovery | Netflix Eureka | Spring Cloud 2023.x |
| API Gateway | Spring Cloud Gateway | Spring Cloud 2023.x |
| Database | MySQL | 8.0 |
| Message Broker | RabbitMQ / Kafka | 3.x / 3.x |
| Authentication | JWT (JJWT) | 0.12.x |
| API Documentation | Swagger/SpringDoc | 2.x |

## 📚 Documentation

### Individual Service Documentation
- [User Service](./user-service/README.md)
- Database Schema: [Database Scripts](./database-scripts/README.md)

### Architecture Diagrams
- System Architecture (Coming Soon)
- Service Dependencies (Coming Soon)
- Database Schema ER (Coming Soon)

## 🧪 Testing

### Sample Users
- **Admin**: admin@courier.com | password: password1234
- **Customer**: john@example.com | password: password1234
- **Agent**: rajesh@courier.com | password: password1234

### Postman Collection
- API collection: [Coming Soon]
- Usage: Import into Postman and set base URL to `http://localhost:8080`

## 🐳 Docker Deployment

```bash
# Build Docker images
docker-compose build

# Start all services
docker-compose up

# Stop services
docker-compose down
```

## 📊 Features

### Core Features ✅
- ✅ User registration with role-based access (Customer, Agent, Admin)
- ✅ JWT-based authentication and authorization
- ✅ Parcel booking with unique tracking IDs
- ✅ Real-time parcel tracking with GPS coordinates
- ✅ Automatic assignment of parcels to delivery agents
- ✅ Payment processing (simulated)
- ✅ Email and SMS notifications on status changes
- ✅ Service discovery with Eureka
- ✅ Centralized configuration management
- ✅ Inter-service communication (REST + Messaging)

### Advanced Features ⭐
- ⭐ Live tracking on map (GPS coordinates from agent)
- ⭐ Fault tolerance with circuit breakers
- ⭐ Distributed tracing with Zipkin
- ⭐ Horizontal scaling with load balancing
- ⭐ Health checks and metrics with Actuator
- ⭐ Swagger API documentation

## 🔐 Security

- **Password Encryption**: BCrypt with strength 10
- **JWT Authentication**: Token-based with 24-hour expiration
- **Role-Based Access Control**: CUSTOMER, AGENT, ADMIN roles
- **API Gateway Security**: JWT validation for protected routes
- **Database Security**: Credentials stored in Config Server

## 👥 Team Collaboration

### Member Responsibilities (as per PRD)
- **Member 1**: User Service
- **Member 2**: Parcel Service + Payment Service
- **Member 3**: Tracking Service + Delivery Service
- **Member 4**: Notification Service + Infrastructure (Eureka, Config, Gateway)

## 📈 Performance Considerations

- Async event processing for notifications
- Database indexing on frequently queried fields
- Connection pooling for database connections
- Caching strategies (To be implemented)
- Load balancing across service instances

## 🚧 Phase Development

### Phase 1: Infrastructure Setup (Week 1)
- Eureka Server
- Config Server
- API Gateway
- Database setup

### Phase 2: Core Services (Week 2-3)
- User Service (Member 1)
- Parcel Service (Member 2)
- Payment Service (Member 2)
- Delivery Service (Member 3)
- Tracking Service (Member 3)
- Notification Service (Member 4)

### Phase 3: Integration & Testing (Week 4)
- End-to-end testing
- Inter-service communication validation
- Circuit breaker testing
- Load testing

### Phase 4: Enhancement & Documentation (Week 5)
- API documentation with Swagger
- Postman collection
- Deployment guide
- Presentation & demo

## 📝 Troubleshooting

### Connection Issues
- Ensure MySQL is running: `mysql -u root -p`
- Check database credentials in `application.yml`
- Verify Eureka Server is accessible at `http://localhost:8761`

### JWT Token Issues
- Check token expiration: 24 hours from issuance
- Verify secret key in Config Server matches across services
- Use "Bearer <token>" format in Authorization header

### Service Registration
- Wait 30-60 seconds for full service discovery
- Check Eureka dashboard: `http://localhost:8761`
- Review logs for service registration errors

## 📞 Support

For issues or questions:
1. Check individual service README files
2. Review logs in `target/logs/` directory
3. Check Eureka Server dashboard for service status
4. Review API Gateway logs for routing issues

## 📄 License

Academic Project - For Educational Purposes Only

---

**Project Type**: Academic Microservices Project  
**Duration**: 5 weeks  
**Team Size**: 4 members  
**Status**: 🟢 In Progress
