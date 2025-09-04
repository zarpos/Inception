FROM php:7.4-fpm

# Instalar extensiones PHP necesarias usando docker-php-ext-install
RUN docker-php-ext-install mysqli pdo pdo_mysql

RUN apt-get update && apt-get -y install \
    curl \
    mariadb-client

# Instalar WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

COPY tools/www.conf /usr/local/etc/php-fpm.d/
COPY tools/wp.sh /usr/local/bin/wp.sh
RUN chmod +x /usr/local/bin/wp.sh

EXPOSE 9000
WORKDIR /var/www/html
CMD ["/usr/local/bin/wp.sh"]

