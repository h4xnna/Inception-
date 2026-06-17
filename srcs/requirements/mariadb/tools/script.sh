#!/bin/bash

mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# Nettoyer tous les fichiers résiduels
rm -f /run/mysqld/mysqld.pid /run/mysqld/mysqld.sock
find /var/lib/mysql -name "*.pid" -delete

# Initialiser la base seulement si elle n'existe pas encore
if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then

    # Lancer mysqld en arrière-plan pour l'init
    mysqld --user=mysql --skip-networking &
    MYSQLD_PID=$!

    # Attendre que le socket soit prêt
    until mysqladmin ping --socket=/run/mysqld/mysqld.sock --silent 2>/dev/null; do
        sleep 1
    done

    mysql --socket=/run/mysqld/mysqld.sock -u root <<EOF2
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
FLUSH PRIVILEGES;
EOF2

    # Stopper et attendre l'arrêt COMPLET avant de continuer
    mysqladmin --socket=/run/mysqld/mysqld.sock -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown
    wait $MYSQLD_PID
    echo "MariaDB init done."
fi

# Relancer en foreground (PID 1)
exec mysqld --user=mysql
