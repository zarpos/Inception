#!/bin/bash
set -e

# Esperar a que MariaDB esté listo
while ! mysqladmin ping -h mariadb --silent; do
    sleep 1
done

# Si WordPress no está instalado, inicializarlo
if [ ! -f /var/www/html/wp-config.php ]; then
    echo "Descargando WordPress..."
    wp core download --allow-root --path=/var/www/html
    
    wp config create --allow-root \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost="mariadb:3306" \
        --path=/var/www/html
    
    wp core install --allow-root \
        --url="https://drubio-m.42.fr" \
        --title="Inception Site" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --path="/var/www/html"
    
    chown -R www-data:www-data /var/www/html
fi

# Iniciar PHP-FPM
php-fpm7.3 -F

