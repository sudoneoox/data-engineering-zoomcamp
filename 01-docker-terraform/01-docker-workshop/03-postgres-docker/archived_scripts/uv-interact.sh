#!/bin/bash

#Since we left the port 5432:5432 for the postgres docker container we can interact it while its running
# -h is for host
# -p is for port
# -u is for user
# -d is for database

uv run pgcli -h localhost -p 5432 -u root -d ny_taxi
