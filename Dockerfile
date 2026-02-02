FROM php:8.2-fpm

# Install dependency
RUN apt update && apt install -y nginx

# Copy konfigurasi Nginx
COPY default.conf /etc/nginx/sites-available/default

# Copy source code
COPY src /var/www/html

# Set permission
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80

CMD service nginx start && php-fpm
