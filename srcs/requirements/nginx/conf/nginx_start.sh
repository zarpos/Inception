#!/bin/bash

# Crear certificado SSL si no existe
if [ ! -f /etc/ssl/certs/nginx.crt ]; then
    echo "Nginx: setting up ssl ..."
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/ssl/private/nginx.key \
        -out /etc/ssl/certs/nginx.crt \
        -subj "/C=ES/ST=Madrid/O=42Madrid/CN=drubio-m.42.fr" \
        -addext "subjectAltName=DNS:drubio-m.42.fr,DNS:localhost"
    echo "Nginx: ssl is set up!"
fi

# Ejecutar nginx
exec nginx -g "daemon off;"

