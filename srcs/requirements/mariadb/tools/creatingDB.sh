#!/bin/bash

export MYSQL_ROOT_PASSWORD=$(cat /run/secrets/MYSQL_ROOT_PASSWORD | tr -d '\n')
export MYSQL_PASSWORD=$(cat /run/secrets/MYSQL_PASSWORD | tr -d '\n')

mysqld -u root --skip-networking &

until mysqladmin ping --silent; do
    sleep 1
done

mysql -u root <<EOF
ALTER USER 'root'@'localhost' IDENTIFIED BY '$MYSQL_ROOT_PASSWORD';
CREATE DATABASE IF NOT EXISTS \`$MYSQL_DB_NAME\`;
CREATE USER IF NOT EXISTS '$MYSQL_DB_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';
GRANT ALL PRIVILEGES ON \`$MYSQL_DB_NAME\`.* TO '$MYSQL_DB_USER'@'%';
EOF

mysqladmin -u root -p"$MYSQL_ROOT_PASSWORD" shutdown

exec mysqld -u root --bind-address=0.0.0.0
