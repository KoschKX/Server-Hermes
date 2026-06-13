# Use an official Python runtime as a parent image
FROM python:3.11-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV HOME=/home/hermes
ENV USER=hermes

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    git \
    zip \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user
RUN useradd -m -s /bin/bash $USER
USER $USER
WORKDIR $HOME/app

# Add Hermes-managed Node.js to PATH
ENV PATH="/home/hermes/.hermes/node/bin:${PATH}"

# Install python dependencies
COPY --chown=$USER:$USER requirements.txt .
RUN pip install --no-cache-dir hermes-agent && pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY --chown=$USER:$USER . .

# Switch to root to create data directory and set permissions
USER root
RUN mkdir -p /data && chown -R $USER:$USER /data
USER $USER

# Expose port if needed (adjust based on agent's needs)
EXPOSE 8000

# Command to run the agent and dashboard
CMD ["sh", "-c", "/home/hermes/.local/bin/hermes dashboard --host 0.0.0.0 --insecure & python main.py"]
