FROM nginx:alpine
COPY site-error/ /usr/share/nginx/html/
EXPOSE 80
