FROM python:3.12-alpine

WORKDIR /app

COPY requirements.txt /app/

RUN pip3 install -r requirements.txt

COPY listener.py /app/

# listener.py writes no files, so it runs as an unprivileged user.
RUN adduser -D -u 1000 app
USER app

CMD ["python3", "listener.py"]