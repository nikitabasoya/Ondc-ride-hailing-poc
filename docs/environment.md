# Environment Configuration

## PostgreSQL

DB_HOST=localhost

DB_PORT=5432

DB_NAME=ondc_rides

DB_USER=postgres

DB_PASSWORD=postgres

## Notes

- Haskell services must read database settings from environment variables.
- Rust services must read database settings from environment variables.
- Do not hardcode connection strings.
- All environments (local, test, production) should use configuration-based database access.
