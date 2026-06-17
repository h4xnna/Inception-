NAME = inception

all:
	mkdir -p /home/hanna/data/mariadb /home/hanna/data/wordpress
	docker compose -f srcs/docker-compose.yml up --build -d

down:
	docker compose -f srcs/docker-compose.yml down

re: fclean all

clean:
	docker compose -f srcs/docker-compose.yml down --rmi all
	docker rm -f mariadb wordpress nginx 2>/dev/null || true

fclean: clean
	rm -rf /home/hanna/data/mariadb/* /home/hanna/data/wordpress/*
	docker volume rm -f srcs_mariadb srcs_wordpress inception_mariadb inception_wordpress 2>/dev/null || true

.PHONY: all down re clean fclean