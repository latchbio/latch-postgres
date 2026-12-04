# python-postgres

## TLS

`get_pool` connects with `sslmode=verify-full` and, for the `verify-*` modes, the AWS RDS global CA bundle shipped in the package (`just update-rds-ca-bundle` refreshes it).

Override per pool with `get_pool(..., sslmode=..., sslrootcert=...)`, or per process with libpq's `PGSSLMODE` and `PGSSLROOTCERT`. Arguments win over the environment.
