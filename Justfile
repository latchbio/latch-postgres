@default:
  just --list --unsorted

publish:
  #!/usr/bin/env bash
  uv publish \
    --token "$(cat credentials/pypi.txt)"

update-rds-ca-bundle:
  curl -fsSL https://truststore.pki.rds.amazonaws.com/global/global-bundle.pem \
    -o src/latch_postgres/rds/global-bundle.pem
  just ca-bundle

ca-bundle:
  cat src/latch_postgres/rds/global-bundle.pem \
    src/latch_postgres/forch/postgres-ca.pem \
    src/latch_postgres/forch/postgres-dev-ca.pem \
    > src/latch_postgres/ca-bundle.pem
