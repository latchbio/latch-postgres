# python-postgres

## TLS

`get_pool` connects with `sslmode=verify-full` and, for the `verify-*` modes, the CA bundle shipped in the package: the AWS RDS global bundle plus the prod and dev Forch PgBouncer CAs (`postgres.forch.internal`). `just update-rds-ca-bundle` refreshes the RDS part; `just ca-bundle` rebuilds the combined file.

Loopback hosts (`localhost`, `127.0.0.1`, `::1`) and Unix sockets default to `prefer`, so local Postgres without TLS keeps working.

When the pool times out, the error includes the last connection failure (for example a certificate error).

Override per pool with `get_pool(..., sslmode=..., sslrootcert=...)`, or per process with libpq's `PGSSLMODE` and `PGSSLROOTCERT`. Arguments win over the environment.
