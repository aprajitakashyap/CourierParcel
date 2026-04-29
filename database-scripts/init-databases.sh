#!/bin/bash

# Database initialization script
# This script creates all required databases for the Courier & Parcel Tracking System

set -e

echo "========================================"
echo "Initializing Courier Parcel Databases"
echo "========================================"

MYSQL_USER="root"
MYSQL_PASSWORD="root"
MYSQL_HOST="localhost"
MYSQL_PORT="3306"

echo "Connecting to MySQL at $MYSQL_HOST:$MYSQL_PORT..."

# Execute all SQL scripts
for sql_file in *.sql; do
    if [ -f "$sql_file" ]; then
        echo ""
        echo "Executing: $sql_file"
        mysql -h "$MYSQL_HOST" -u "$MYSQL_USER" -p"$MYSQL_PASSWORD" < "$sql_file"
        echo "✓ $sql_file completed successfully"
    fi
done

echo ""
echo "========================================"
echo "All databases initialized successfully!"
echo "========================================"
echo ""
echo "Created databases:"
echo "  1. user_db"
echo "  2. parcel_db"
echo "  3. payment_db"
echo "  4. tracking_db"
echo "  5. delivery_db"
echo "  6. notification_db"
echo ""
