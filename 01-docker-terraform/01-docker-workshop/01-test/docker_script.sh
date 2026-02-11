#!/bin/bash

#INFO: Run the docker python image in an interactive terminal
# Forward this test directory and link it to the dockers :/app/test directory
docker run -it --entrypoint=bash -v $PWD:/app/test python:3.14-slim
