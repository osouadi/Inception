up:
	sudo mkdir -p /home/osouadi/data/wp_data
	sudo mkdir -p /home/osouadi/data/db_data
	docker compose -f srcs/docker-compose.yml up --build

clean:
	docker compose -f srcs/docker-compose.yml down

down:
	docker compose -f srcs/docker-compose.yml down --rmi all -v
	sudo rm -rf /home/osouadi/data/wp_data/*
	sudo rm -rf /home/osouadi/data/db_data/*

fclean:
	docker compose -f srcs/docker-compose.yml down --rmi all -v
	docker system prune -f
	sudo rm -rf /home/osouadi/data/*
	sudo rm -rf /home/osouadi/data/*

re: fclean up

.PHONY: up clean fclean re
