FROM python:3.12-slim
# changed to 'slim' version
WORKDIR /api
COPY requirements.txt .
RUN ["pip", "install", "--no-cache-dir", "-r", "requirements.txt"]
# order changed. first copy and install requierments.txt to be able to use cache after changes in code.
COPY /app ./app
# keeping /app
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0" , "--port",  "8000"] 
# host 0.0.0.0 added, changed to Exec form.
