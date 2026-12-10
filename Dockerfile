# Static site served by a small nginx image. GitHub builds it; Bash Cloud only runs it.
FROM nginx:1.27-alpine
ENV PORT=3000
COPY index.html /usr/share/nginx/html/
COPY img/ /usr/share/nginx/html/img/
RUN rm -f /etc/nginx/conf.d/default.conf
COPY docker/nginx.conf.template /etc/nginx/templates/default.conf.template
EXPOSE 3000
