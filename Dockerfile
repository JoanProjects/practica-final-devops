# Use a stable, lightweight Python image
FROM python:3.12-slim

# Set the working directory
WORKDIR /app

# Copy the requirements file
COPY requirements.txt .

# Install all dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application and test files
COPY . .

# Expose the port (for documentation, Render provides the actual port)
EXPOSE 5000

# The command to run the application in production using Gunicorn.
# It uses the PORT environment variable that Render will provide.
CMD gunicorn --bind 0.0.0.0:${PORT} --workers 1 app:app