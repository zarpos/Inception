FROM nginx:alpine  # ✅ Usar imagen oficial con nginx

RUN apk add --no-cache openssl  # ✅ Correcto para Alpine

RUN mkdir -p /etc/ssl/private && \
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/ssl/private/drubio-m.key \
    -out /etc/ssl/certs/drubio-m.crt \
    -subj "/C=ES/ST=Madrid/O=42Madrid/CN=drubio-m.42.fr"

# ✅ Copiar desde ubicación correcta a ubicación correcta
COPY ./conf/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80 443

