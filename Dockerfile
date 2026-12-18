# Base Image
FROM python:3.12

# Working directory
WORKDIR /app

# Copy 
COPY . /app

# Install requirements
RUN pip install -r requirements.txt

# Expose the port
EXPOSE 9999

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "9999"]