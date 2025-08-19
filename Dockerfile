# Use slim Python base image
FROM python:3.12-slim

# Environment variables
ENV PYTHONDONTWRITEBYTECODE=1 
ENV  PYTHONUNBUFFERED=1 

# Set work directory
WORKDIR /app


# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the project
COPY . .

# Collect static files at build time
RUN python manage.py collectstatic --noinput

# Expose Django app port
EXPOSE 8000

CMD [ "python", "manage.py", "runserver", "0.0.0.0:8000" ]