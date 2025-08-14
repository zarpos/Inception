FROM debian:bullseye

ARG DB_NAME MYSQL_ADMIN_USER MYSQL_PASSWORD MYSQL_ROOT_PASSWORD

RUN apt-get update && apt-get install -y mariadb-server

COPY /tools/50-server.cnf /etc/mysql/mariadb.conf.d/

# Inicializar la base de datos
RUN mysql_install_db --user=mysql --datadir=/var/lib/mysql

# Crear script de configuración
RUN echo "#!/bin/bash" > /start.sh && \
    echo "mysqld_safe --user=mysql --datadir=/var/lib/mysql --skip-grant-tables &" >> /start.sh && \
    echo "sleep 5" >> /start.sh && \
    echo "mysql -e \"CREATE DATABASE IF NOT EXISTS ${DB_NAME};\"" >> /start.sh && \
    echo "mysql -e \"CREATE USER IF NOT EXISTS '${MYSQL_ADMIN_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';\"" >> /start.sh && \
    echo "mysql -e \"GRANT ALL PRIVILEGES ON *.* TO '${MYSQL_ADMIN_USER}'@'%';\"" >> /start.sh && \
    echo "mysql -e \"ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';\"" >> /start.sh && \
    echo "mysql -e \"FLUSH PRIVILEGES;\"" >> /start.sh && \
    echo "mysqladmin -u root -p${MYSQL_ROOT_PASSWORD} shutdown" >> /start.sh && \
    echo "exec mysqld_safe --user=mysql --datadir=/var/lib/mysql" >> /start.sh && \
    chmod +x /start.sh

CMD ["/start.sh"]

