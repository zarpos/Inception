FROM debian:bullseye

RUN apt-get -y update && apt-get -y upgrade && apt install -y nginx openssl

RUN openssl req -x509 -days 365 -newkey rsa:2048 -nodes \
	-subj "/C=ES/ST=MADRID/L=MADRID/O=42Madrid/CN=drubio-m.42.fr" \
	-keyout /etc/ssl/private/drubio-m.key \
	-out /etc/ssl/certs/drubio-m.crt

COPY ./conf/nginx.conf  /etc/nginx/conf.d/nginx.conf

EXPOSE 443
ENTRYPOINT [ "nginx", "-g","daemon off;" ]
