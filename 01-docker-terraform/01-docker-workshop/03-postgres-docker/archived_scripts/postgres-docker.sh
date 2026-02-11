#!/usr/bin/bash
# WARNING: NOT NEEDED ANYMORE MANAGED BY DOCKER-COMPOSE

# -e means pass environment variables

# -v means volume in this context copy from
# internal volume of docker ny_taxi_postgres_data and put it to /var/lib/postgresql

# -p means port assign docker to port 5432:5432 open it

# use docker image postgres:18 indicating the version
docker run -it --rm \
  -e POSTGRES_USER="root" \
  -e POSTGRES_PASSWORD="root" \
  -e POSTGRES_DB="ny_taxi" \
  -v ny_taxi_postgres_data:/var/lib/postgresql \
  -p 5432:5432 \
  --network=pg-network \
  --name pgdatabase \
  postgres:18
