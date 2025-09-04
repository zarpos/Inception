FROM debian:bullseye
#FROM debian:10.11

RUN apt-get update && apt-get -y install \
    curl \
    php7.3-fpm \
    php7.3-mysqli \
    mariadb-client

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

COPY conf/www.conf /etc/php/7.3/fpm/pool.d/

FROM wordpress:php7.3-fpm

# Instalar WP-CLI y dependencias (mantén tus RUN anteriores)

# Copiar pool de PHP-FPM y script de configuración
COPY conf/www.conf /etc/php/7.3/fpm/pool.d/
COPY tools/wp.sh /usr/local/bin/wp.sh
RUN chmod +x /usr/local/bin/wp.sh

EXPOSE 9000
WORKDIR /var/www/html
ENTRYPOINT ["wp.sh"]


RUN mkdir -p /run/php
RUN chmod 755 /run/php

COPY ./tools/wp.sh /usr/local/bin/configure.sh
RUN chmod +x /usr/local/bin/configure.sh

EXPOSE 9000

WORKDIR /var/www/html/

CMD ["/usr/local/bin/configure.sh"]
