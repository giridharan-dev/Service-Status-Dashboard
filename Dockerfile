FROM nginx:alpine
WORKDIR /usr/share/nginx/html
COPY index.html
COPY services.json
EXPOSE 80
