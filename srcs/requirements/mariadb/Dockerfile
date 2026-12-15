FROM	debian:bookworm

COPY ./tools/creatingDB.sh /creatingDB.sh

RUN	apt update &&							\
	apt install -y mariadb-server &&		\
	mkdir -p /run/mysqld &&					\
	chmod +x /creatingDB.sh

CMD ["/creatingDB.sh"]
