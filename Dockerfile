# Context Custodians - Docker Container
FROM python:3.9-slim

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONPATH=/app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user with UID 1000 (matches host user)
RUN useradd --create-home --shell /bin/bash --uid 1000 vmw

# Set work directory
WORKDIR /app

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY vmw/ ./vmw/
COPY setup.py .
COPY MANIFEST.in .
COPY LICENSE .
COPY README.md .

# Install the package
RUN pip install -e .

# Create workspace mount point and set permissions
RUN mkdir -p /workspace && chown vmw:vmw /workspace

# Switch to non-root user
USER vmw

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD vmw status --json | grep -q '"status": "healthy"' || exit 1

# Default command
CMD ["vmw", "start", "--daemon"]