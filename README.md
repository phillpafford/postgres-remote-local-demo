# Local "Remote" Database Setup

This project runs a standalone Postgres 16 instance in Docker to simulate our remote production environment. It relies on ephemeral storage and auto-provisioning scripts to ensure a clean, consistent testing state every time you restart it.

## Project Structure

```text
.
├── .gitignore
├── README.md
├── LICENSE
├── docker-compose.yml       # Container definition
├── setup-host.sh            # DNS helper for Mac/Linux
├── windows-setup-host.ps1   # DNS helper for Windows
├── run-tests.sh             # Test runner script (Mac/Linux)
├── run-tests.ps1            # Test runner script (Windows)
├── init-scripts/            # SQL scripts executed on DB creation
│   ├── 01-schema.sql        # DDL: Tables and constraints
│   ├── 02-seed.sql          # DML: Insert dummy data
│   └── 03-views.sql         # DDL: Convenience views
└── tests/                   # Verification queries
    ├── 01-counts.sql
    ├── 02-relationships.sql
    ├── 03-customer-spend.sql
    └── 04-view-check.sql
```

## Prerequisites
- Docker & Docker Compose
- PostgreSQL Client (optional, for manual connection)

**Windows Users:**
By default, PowerShell may block the execution of scripts. If you see a permission error, run the following command in PowerShell to allow local scripts to run:
```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

## Installation

### 1. Configure Local DNS (Optional)
To simulate a real remote connection string (and avoid confusion with `localhost`), we map a custom hostname to your local machine.

**Mac/Linux:**
Run the setup script included in this folder:
```bash
chmod +x setup-host.sh
./setup-host.sh
```

**Windows:**
Run the PowerShell script included in this folder (accept the Administrator prompt if asked):
```powershell
./windows-setup-host.ps1
```

### 2. Start the Database
Spin up the container. This will automatically execute all SQL scripts found in the `./init-scripts` folder.

```bash
docker-compose up -d
```

### 3. Verify the Status
Check that the container is running and port 5433 is open:

```bash
docker-compose ps
```

To confirm the database initialized correctly and ran the seed scripts, check the logs:

```bash
docker-compose logs -f
```
*You should see lines indicating `01-schema.sql`, `02-seed.sql`, etc., have been executed.*

## Connecting to the Database

Configure your application, IDE, or SQL client with the following details:

| Parameter | Value | Note |
| :--- | :--- | :--- |
| **Host** | `fake-remote-db.local` | Use `localhost` if you skipped Step 1 |
| **Port** | `5433` | Changed from default 5432 to avoid conflicts |
| **User** | `remote_user` | |
| **Password** | *(empty)* | configured via `POSTGRES_HOST_AUTH_METHOD: trust` |
| **Database** | `remote_example` | |
| **Schema** | `bookstore_ops` | Tables are NOT in the `public` schema |

### Connection via Terminal (psql)
If you have `psql` installed, you can test the connection immediately:

```bash
psql -h fake-remote-db.local -p 5433 -U remote_user -d remote_example
```

Once connected, set the search path to see your tables:
```sql
SET search_path TO bookstore_ops;
\dt
```

## Running Validation Tests

We have a suite of SQL scripts in the `tests/` directory to validate the schema, data integrity, and views.

To run the full test suite, simply execute the runner script. This uses `docker exec`, so you do not need a local SQL client installed.

**Mac/Linux:**
```bash
chmod +x run-tests.sh
./run-tests.sh
```

**Windows (PowerShell):**
```powershell
./run-tests.ps1
```

## Common Operations

### Resetting the Database
Since data persistence is disabled for testing, restarting the container destroys all data and re-runs the seed scripts. This is perfect for resetting your test environment.

```bash
# Stop and remove the container
docker-compose down

# Start fresh (re-runs all init-scripts)
docker-compose up -d
```

### Modifying Schema or Data
1. Edit the files in `./init-scripts/` (e.g., add a new table to `01-schema.sql`).
2. Run the reset commands above.
3. The new schema will be applied immediately.

### Cleaning Up
To stop the database and remove the network:

```bash
docker-compose down
```

### Deep Clean (Remove Images & Artifacts)
To completely remove the Docker containers, networks, volumes, and the downloaded Postgres image (freeing up disk space):

```bash
docker-compose down --rmi all -v --remove-orphans
```