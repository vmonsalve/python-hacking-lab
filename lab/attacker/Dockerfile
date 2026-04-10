FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    nmap \
    tcpdump \
    netcat-openbsd \
    curl \
    wget \
    iputils-ping \
    && apt-get clean

# Directorio de trabajo compartido
RUN mkdir -p /workspace
WORKDIR /workspace

CMD ["bash"]