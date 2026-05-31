# Use an official, lightweight Python runtime as a parent image
FROM python:3.10-slim

# Set the working directory in the container
WORKDIR /app

# Copy the current directory contents into the container at /app location
COPY . /app

# Run test.py when the container launches
CMD ["python3", "test.py"]