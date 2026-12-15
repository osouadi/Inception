#!/bin/bash

export MYSQL_PASSWORD=$(cat /run/secrets/MYSQL_PASSWORD | tr -d '\n')
export WORDPRESS_ADMIN_PASSWORD=$(cat /run/secrets/WORDPRESS_ADMIN_PASSWORD | tr -d '\n')
export WORDPRESS_USER_PASSWORD=$(cat /run/secrets/WORDPRESS_USER_PASSWORD | tr -d '\n')

until nc -z mariadb 3306; do
  sleep 1
done

wp config create \
    --dbname="$MYSQL_DB_NAME" \
    --dbuser="$MYSQL_DB_USER" \
    --dbpass="$MYSQL_PASSWORD" \
    --dbhost="$MYSQL_DB_HOST" \
    --allow-root

wp core install \
    --url="https://$DOMAIN_NAME" \
    --title="$TITLE" \
    --admin_user="$WORDPRESS_ADMIN" \
    --admin_password="$WORDPRESS_ADMIN_PASSWORD" \
    --admin_email="$ADMIN_EMAIL" \
    --allow-root \
    --skip-email

wp user create \
    "$WORDPRESS_USER" \
    "$USER_EMAIL" \
    --user_pass="$WORDPRESS_USER_PASSWORD" \
    --allow-root

exec php-fpm8.2 -F
