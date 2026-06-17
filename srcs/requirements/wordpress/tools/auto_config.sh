#!/bin/bash

WP_PATH="/var/www/html"

# Attendre que MariaDB soit prêt
until mysqladmin ping -h mariadb -u"${MYSQL_USER}" -p"${MYSQL_PASSWORD}" --silent 2>/dev/null; do
    echo "Waiting for MariaDB..."
    sleep 2
done

# Télécharger WordPress si absent du volume
if [ ! -f "$WP_PATH/wp-login.php" ]; then
    echo "Downloading WordPress..."
    wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /tmp
    tar -xzf /tmp/wordpress-6.0-fr_FR.tar.gz --strip-components=1 -C "$WP_PATH"
    rm /tmp/wordpress-6.0-fr_FR.tar.gz
    chown -R www-data:www-data "$WP_PATH"
fi

# Créer wp-config.php si absent
if [ ! -f "$WP_PATH/wp-config.php" ]; then
    echo "Creating wp-config.php..."
    wp config create \
        --allow-root \
        --dbname="${MYSQL_DATABASE}" \
        --dbuser="${MYSQL_USER}" \
        --dbpass="${MYSQL_PASSWORD}" \
        --dbhost="mariadb:3306" \
        --path="$WP_PATH"
fi

# Installer WordPress si pas encore installé
if ! wp core is-installed --allow-root --path="$WP_PATH" 2>/dev/null; then
    echo "Installing WordPress..."
    wp core install \
        --allow-root \
        --url="https://${DOMAIN_NAME}" \
        --title="Inception" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --path="$WP_PATH"

    wp user create "${WP_USER}" "${WP_USER_EMAIL}" \
        --role=author \
        --user_pass="${WP_USER_PASSWORD}" \
        --allow-root \
        --path="$WP_PATH"
fi

# Créer le dossier socket php si nécessaire
mkdir -p /run/php

echo "Starting PHP-FPM..."
exec php-fpm8.2 -F
