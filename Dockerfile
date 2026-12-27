ARG PYTHON_VERSION=3.13.0
FROM python:${PYTHON_VERSION}-slim AS base

LABEL maintainer="steliomo@gmail.com" 

VOLUME [ "/opt/care-signal/data" ]

WORKDIR /opt/care-signal/data/care-signal/integ

ENV PYTHONPATH="/opt/care-signal/data/care-signal"

# Prevents Python from writing pyc files.
ENV PYTHONDONTWRITEBYTECODE=1

# Keeps Python from buffering stdout and stderr to avoid situations where
# the application crashes without emitting any logs due to buffering.
ENV PYTHONUNBUFFERED=1

RUN python -m pip install --upgrade pip
RUN python -m pip install "fastapi[standard]"
RUN python -m pip install pandas
RUN python -m pip install python-multipart
RUN python -m pip install xgboost-cpu
RUN python -m pip install sqlalchemy
RUN python -m pip install pymysql
RUN python -m pip install scikit-learn==1.10.0 joblib==1.6.0 imbalanced-learn==0.14.2

# Expose the port that the application listens on.
EXPOSE 8000

# Run the application.
CMD python3 -m fastapi run app.py