FROM nginx:stable

LABEL maintainer="Pathnex DevOps Team"
LABEL project="Pathnex Day10"

WORKDIR /usr/share/nginx/html

COPY index.html .

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
