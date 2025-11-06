FROM ubuntu:22.04

RUN apt update && apt install -y coturn && apt clean

# разрешаем работать без внешней базы
RUN echo "TURNSERVER_ENABLED=1" > /etc/default/coturn

# Конфигурация TURN-сервера
RUN echo "\
listening-port=3478\n\
fingerprint\n\
lt-cred-mech\n\
realm=render-turn\n\
user=render:turnpass\n\
verbose\n\
no-cli\n\
no-tls\n\
no-dtls\n\
" > /etc/turnserver.conf

EXPOSE 3478/udp
EXPOSE 3478/tcp

ENTRYPOINT ["/usr/bin/turnserver", "-c", "/etc/turnserver.conf"]
