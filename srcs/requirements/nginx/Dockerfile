FROM debian:bookworm

RUN apt update && apt install -y nginx openssl netcat-openbsd  && \
    openssl req -x509 -newkey rsa:2048 -keyout /etc/ssl/private/certificate_key.key -out /etc/ssl/certs/certificate.cert -days 365 -nodes -subj "/CN=osouadi.42.fr"

COPY ./conf/default.conf /etc/nginx/conf.d/.

COPY ./tools/startNginx.sh /startNginx.sh

CMD ["/startNginx.sh"]
