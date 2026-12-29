FROM nginx:alpine

LABEL maintainer="Devops Engineer"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
