FROM nginx:alpine
WORKDIR /usr/share/nginx/html
COPY index.html services.json
EXPOSE 80
