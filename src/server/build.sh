#!/bin/bash
docker pull nginx
docker run -d -p 81:81 --name temp_5 nginx
docker cp ./server.c temp_5:/etc/nginx
docker cp ./nginx.conf temp_5:/etc/nginx
docker exec temp_5 apt-get update
docker exec temp_5 apt-get install -y gcc spawn-fcgi libfcgi-dev
docker exec temp_5 gcc /etc/nginx/server.c -o /etc/nginx/webserver -l fcgi
docker exec temp_5 spawn-fcgi -p 8080 /etc/nginx/webserver
docker exec temp_5 nginx -s reload
curl http://localhost:81/

