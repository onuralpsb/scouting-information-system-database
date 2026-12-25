#!/bin/bash
# Run one or more SQL files from this project inside the SQL Server container.
# Usage: ./scripts/run_sql.sh queries/02_joins.sql
set -euo pipefail
cd "$(dirname "$0")/.."
[ $# -gt 0 ] || { echo "Usage: ./scripts/run_sql.sh path/to/file.sql ..." >&2; exit 1; }

for file in "$@"; do
  echo "== $file"
  docker compose exec -T sqlserver bash -c \
    '/opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -I -b -W -i "/project/$1"' _ "$file"
done
