FROM debian:bullseye

# Evitar prompts interactivos
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    apache2 \
    openssh-server \
    vsftpd \
    rsyslog \
    curl \
    net-tools \
    iputils-ping \
    && apt-get clean

# Directorio de trabajo compartido
RUN mkdir -p /workspace
WORKDIR /workspace

# Configuración básica de Apache
RUN echo '<h1>Vulnerable Web Server</h1>' > /var/www/html/index.html

# Configuración SSH (débil a propósito para laboratorio)
RUN mkdir /var/run/sshd
RUN echo 'root:1234' | chpasswd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Configuración FTP básica
RUN echo 'local_enable=YES' >> /etc/vsftpd.conf
RUN echo 'write_enable=YES' >> /etc/vsftpd.conf

# Exponer puertos
EXPOSE 80 22 21

# Script de arranque simple
CMD ["bash", "-c", "service rsyslog start && service apache2 start && service ssh start && service vsftpd start && exec bash"]