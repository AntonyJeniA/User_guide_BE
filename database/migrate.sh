#!/bin/bash

# Configuration
DB_NAME="bill_tracker"
MIGRATIONS_DIR="/migrations"
MIGRATIONS_TABLE="bt_migrations"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "Starting database migrations..."

# Wait for MySQL to be ready
until mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -e "select 1" > /dev/null 2>&1; do
  echo "Waiting for MySQL to be ready..."
  sleep 2
done

# Loop through SQL files in order
for file in $(ls $MIGRATIONS_DIR/*.sql | sort); do
    filename=$(basename "$file")
    
    # Check if migration was already executed
    # Note: 000_migrations.sql creates the table itself, so we handle it specially
    if [ "$filename" != "000_migrations.sql" ]; then
        EXISTS=$(mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -D "$DB_NAME" -N -e "SELECT COUNT(*) FROM $MIGRATIONS_TABLE WHERE migration_name='$filename';")
        if [ "$EXISTS" -eq 1 ]; then
            echo -e "Skipping: $filename (Already executed)"
            continue
        fi
    fi

    echo -n "Executing: $filename... "
    
    # Execute the SQL file
    if mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$DB_NAME" < "$file"; then
        # Record successful migration (if not the init script)
        if [ "$filename" != "000_migrations.sql" ]; then
            mysql -uroot -p"$MYSQL_ROOT_PASSWORD" -D "$DB_NAME" -e "INSERT INTO $MIGRATIONS_TABLE (migration_name) VALUES ('$filename');"
        fi
        echo -e "${GREEN}SUCCESS${NC}"
    else
        echo -e "${RED}FAILED${NC}"
        exit 1
    fi
done

echo "Migrations completed successfully!"
