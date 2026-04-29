#!/bin/bash

# Configuration
CONTAINER_NAME="billing-app-db"
DB_NAME="user_guide"
ROOT_PWD="root"
SOURCE_DIR="./database/source"
MIGRATIONS_DIR="./database/migrations"

# 1. Detect Python
PYTHON_CMD=$(command -v python3 || command -v python)
if [ -z "$PYTHON_CMD" ]; then echo "Error: Python not found"; exit 1; fi

echo "===> User Guide Migration <==="

# 2. Silently prepare the prefixed SQL files
$PYTHON_CMD - <<'EOF'
import os, re
src_dir, out_dir = "./database/source", "./database/migrations"
# Prefixing disabled as per user request
tables = []

def prefix(c):
    return c

if not os.path.exists(out_dir): os.makedirs(out_dir)

# Clear old migrations to avoid confusion
for f in os.listdir(out_dir):
    if f.endswith(".sql"): os.remove(os.path.join(out_dir, f))

# Process all .sql files in source
sql_files = sorted([f for f in os.listdir(src_dir) if f.endswith(".sql")])
for i, f_in in enumerate(sql_files, 1):
    f_out = f"{i:03d}_{f_in}"
    with open(os.path.join(src_dir, f_in), 'r', encoding='utf-8') as f:
        with open(os.path.join(out_dir, f_out), 'w', encoding='utf-8') as o:
            o.write(prefix(f.read()))

# Merge Data if folder exists
data_p = os.path.join(src_dir, "02_data")
if os.path.exists(data_p) and os.path.isdir(data_p):
    with open(os.path.join(out_dir, f"{len(sql_files)+1:03d}_data.sql"), 'w', encoding='utf-8') as o:
        for f in sorted(os.listdir(data_p)):
            if f.endswith(".sql"):
                with open(os.path.join(data_p, f), 'r') as file: o.write(prefix(file.read()) + "\n")
EOF

# 3. Create tracking table if missing
docker exec $CONTAINER_NAME mysql -uroot -p$ROOT_PWD -e "CREATE TABLE IF NOT EXISTS ug_migrations (id INT AUTO_INCREMENT PRIMARY KEY, migration_name VARCHAR(255), executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);" $DB_NAME &>/dev/null

# 4. Run any new migrations
echo "Executing migrations..."
for file in $(ls $MIGRATIONS_DIR/*.sql | sort); do
    name=$(basename "$file")
    
    EXISTS=$(docker exec $CONTAINER_NAME mysql -uroot -p$ROOT_PWD -N -e "SELECT COUNT(*) FROM ug_migrations WHERE migration_name='$name';" $DB_NAME 2>/dev/null)
    
    if [ "$EXISTS" != "1" ]; then
        echo -n "  Applying $name... "
        # SHOWING ERRORS NOW (Removed &>/dev/null)
        if (echo "SET FOREIGN_KEY_CHECKS=0;"; cat "$file"; echo "SET FOREIGN_KEY_CHECKS=1;") | docker exec -i $CONTAINER_NAME mysql -uroot -p$ROOT_PWD $DB_NAME; then
            docker exec $CONTAINER_NAME mysql -uroot -p$ROOT_PWD -e "INSERT INTO ug_migrations (migration_name) VALUES ('$name');" $DB_NAME
            echo "SUCCESS"
        else
            echo "FAILED"; exit 1
        fi
    else
        echo "  Skipping $name (already applied)"
    fi
done

echo "===> Done! Your database is ready. <==="
