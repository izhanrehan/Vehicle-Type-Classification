# Python 3.10 slim base image
FROM python:3.10-slim

# Container ke andar working directory
WORKDIR /app

# Requirements copy karke install karein
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Project files copy karein
COPY . .

# Container start hone par yeh script chalegi
CMD ["python", "ConfusionMatrix.py"]
