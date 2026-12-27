FROM python:3.11-slim

LABEL maintainer='<author>'
LABEL version='0.0.0-dev.0-build.0'

WORKDIR /code
ADD . /code

RUN pip install --no-cache-dir -r requirements.txt && \
    groupadd -r webssh && \
    useradd -r -s /bin/false -g webssh webssh && \
    chown -R webssh:webssh /code

EXPOSE 8888/tcp
USER webssh
CMD ["python", "run.py", "--port=8888", "--xsrf=False", "--origin=*"]
