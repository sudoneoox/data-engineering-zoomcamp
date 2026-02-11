# what to base our image from
FROM python:3.14-slim

# Copy uv package from Dockerfile on web and set path to as uv and copy it to /bin on docker system
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/

# Directory to set container in 
WORKDIR /code

# Set uv virtualenv into path
ENV PATH="/code/.venv/bin:$PATH"


# Copy these three files in our project into the docker container since uv needs them
COPY pyproject.toml .python-version uv.lock ./

# Download dependencies from uv.lock file
RUN uv sync --locked

# Copy the pipeline.py file into /code in the docker container
# Result will be /code/pipeline.py
COPY ingest_data.py .

# What commands to run on entry to docker container
# Since we set uv virtualenv to path we don't have to add uv run in the beginning
ENTRYPOINT ["python", "ingest_data.py"]

