FROM python:3.10-slim
WORKDIR /app
COPY . /app
RUN pip install flask
ENV HOST=0.0.0.0
CMD ["python", "src/app.py"]
