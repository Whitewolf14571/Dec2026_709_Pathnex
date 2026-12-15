
# Day 12 - Docker Volume
FROM ubuntu:22.04

# Install required utilities
RUN apt-get update && \
    apt-get install -y --no-install-recommends coreutils && \
    rm -rf /var/lib/apt/lists/*

# Create application data directory
RUN mkdir -p /opt/pathnex/data

# Define persistent volume
VOLUME ["/opt/pathnex/data"]

# Write activity logs into the mounted volume
CMD ["bash", "-c", "while true; do date >> /opt/pathnex/data/activity.log; sleep 10; done"]
