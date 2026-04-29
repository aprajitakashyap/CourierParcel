# Database Scripts

This directory contains SQL scripts to initialize all databases for the Courier & Parcel Tracking System.

## Databases

1. **user_db** - User authentication and management
2. **parcel_db** - Parcel booking and management
3. **payment_db** - Payment records and transactions
4. **tracking_db** - Real-time tracking and location updates
5. **delivery_db** - Delivery agents, zones, and assignments
6. **notification_db** - Notification history and preferences

## Quick Setup

### Option 1: Using the Initialization Script
```bash
chmod +x init-databases.sh
./init-databases.sh
```

### Option 2: Manual Setup
```bash
# Create databases with individual scripts
mysql -u root -p < 01_user_db.sql
mysql -u root -p < 02_parcel_db.sql
mysql -u root -p < 03_payment_db.sql
mysql -u root -p < 04_tracking_db.sql
mysql -u root -p < 05_delivery_db.sql
mysql -u root -p < 06_notification_db.sql
```

### Option 3: All in One
```bash
mysql -u root -p < all-databases.sql
```

## Verify Installation

```bash
# Connect to MySQL
mysql -u root -p

# Show all databases
SHOW DATABASES;

# Check tables in each database
USE user_db;
SHOW TABLES;
```

## Default Connection

- **Host**: localhost
- **Port**: 3306
- **Username**: root
- **Password**: root
- **Character Set**: utf8mb4

Update credentials in application.yml files if different.

## Sample Data

Default sample data is included in user_db.sql for testing:
- Admin User: admin@courier.com
- Customer: john@example.com
- Delivery Agent: rajesh@courier.com

Default password for all: (BCrypt encrypted - use "password1234" for the plaintext value)

## Resetting Databases

To drop all databases and start fresh:

```bash
mysql -u root -p -e "DROP DATABASE IF EXISTS user_db;
DROP DATABASE IF EXISTS parcel_db;
DROP DATABASE IF EXISTS payment_db;
DROP DATABASE IF EXISTS tracking_db;
DROP DATABASE IF EXISTS delivery_db;
DROP DATABASE IF EXISTS notification_db;"
```

Then re-run the initialization scripts.
