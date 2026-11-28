all: build

build:
	docker builder build -f 7.4/Dockerfile -t closehandle/php-fpm:7.4 --network host 7.4
	docker builder build -f 8.0/Dockerfile -t closehandle/php-fpm:8.0 --network host 8.0
	docker builder build -f 8.1/Dockerfile -t closehandle/php-fpm:8.1 --network host 8.1
	docker builder build -f 8.2/Dockerfile -t closehandle/php-fpm:8.2 --network host 8.2
	docker builder build -f 8.3/Dockerfile -t closehandle/php-fpm:8.3 --network host 8.3
	docker builder build -f 8.4/Dockerfile -t closehandle/php-fpm:8.4 --network host 8.4
	docker builder build -f 8.5/Dockerfile -t closehandle/php-fpm:8.5 --network host 8.5
	docker builder build -f 8.6/Dockerfile -t closehandle/php-fpm:8.6 --network host 8.6
	docker builder prune -af

clean:
	docker system prune -af
	docker volume prune -af
