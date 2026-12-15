FROM debian:bookworm

WORKDIR	/var/www/html

COPY ./tools/start-php-fpm.sh /start-php-fpm.sh

RUN apt update && apt install -y				\
	netcat-openbsd								\
	curl										\
    php8.2-fpm									\
    php8.2-mysql &&								\
	curl -O https://wordpress.org/latest.tar.gz &&	\
	tar -xf latest.tar.gz &&					\
	rm -f latest.tar.gz &&						\
	mv wordpress/* /var/www/html &&				\
	rm -rf wordpress &&							\
	curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar &&	\
	mv wp-cli.phar /usr/local/bin/wp &&		\
	cp wp-config-sample.php wp-config.php &&	\
	chmod +x /start-php-fpm.sh &&				\
	rm /var/www/html/wp-config.php

COPY ./conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

CMD ["/start-php-fpm.sh"]
