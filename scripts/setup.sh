#!/bin/bash
# Build the database from scratch. This drops and recreates every table.
set -euo pipefail
cd "$(dirname "$0")/.."
./scripts/run_sql.sh sql/*.sql
echo "SCOUTINGDB is ready."
