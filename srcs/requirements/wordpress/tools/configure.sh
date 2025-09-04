#!/bin/bash
set -e

# Si /var/www/html/wp-config.php no existe, inicializar WordPress
if [ ! -f /var/www/html/wp-config.php ]; then
    echo "Inicializando WordPress en volumen..."
    # Copiar archivos desde /usr/src/wordpress (directorio de la imagen oficial)
    cp -R /usr/src/wordpress/* /var/www/html/
    chown -R www-data:www-data /var/www/html
fi

# Configurar WordPress con WP-CLI (opcional, usa tu comando actual)
wp core install --url="http://drubio-m.42.fr" --title="Inception" --admin_user="$WP_ADMIN_USER" \
    --admin_password="$WP_ADMIN_PASSWORD" --admin_email="$WP_ADMIN_EMAIL" --path="/var/www/html" --skip-email

# Iniciar PHP-FPM
php-fpm7.3 -F

