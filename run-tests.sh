#!/usr/bin/env bash

# Configuration
CONTAINER_NAME="local_remote_db"
DB_USER="remote_user"
DB_NAME="remote_example"

echo "Starting Test Suite..."

# Loop through all .sql files in the tests directory
for file in tests/*.sql; do
    echo ""
    echo "Running Test: $file"
    echo "----------------------------------------"
    
    # Run the SQL file inside the docker container
    docker exec -i $CONTAINER_NAME psql -U $DB_USER -d $DB_NAME < "$file"
done

echo ""
echo "All tests executed."