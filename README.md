# Hermes Agent Docker Installation

This project provides a Dockerized environment for the Hermes agent.

## Structure
- `Dockerfile`: Defines the container image.
- `docker-compose.yml`: Orchestrates the container and manages the external data volume.
- `.dockerignore`: Prevents unnecessary files from being included in the image.
- `/data`: External folder for persistent data storage.

## Installation & Setup

### 1. Prerequisites
- Docker and Docker Compose installed on your machine.

### 2. Setup Data Folder
Create a `data` directory in the project root to store persistent agent data:
```bash
mkdir data
```

### 3. Build and Run
Use Docker Compose to build the image and start the agent in the background:
```bash
docker-compose up -d --build
```

### 4. Managing the Agent
- **View Logs**: `docker-compose logs -f`
- **Stop Agent**: `docker-compose down`
- **Restart Agent**: `docker-compose restart`
- **Enter Container**: `docker exec -it hermes-agent /bin/bash`

## Configuration
The agent is configured to use `/data` inside the container, which is mapped to the `./data` folder on your host machine via the `docker-compose.yml` volume mapping.
