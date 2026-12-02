FROM php:8.2-apache

RUN printf "upload_max_filesize=100M\npost_max_size=105M\n" \
    > /usr/local/etc/php/conf.d/uploads.ini

ENV DB_FILE=/data/database.db

COPY . /var/www/html/

RUN rm -f /var/www/html/Dockerfile /var/www/html/README.md /var/www/html/.gitignore \
 && mkdir -p /data/uploads \
 && rm -rf /var/www/html/uploads \
 && ln -s /data/uploads /var/www/html/uploads \
 && chown -R www-data:www-data /var/www/html /data

EXPOSE 80
