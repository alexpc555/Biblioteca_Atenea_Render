FROM php:8.3-apache
RUN apt-get update && apt-get install -y --no-install-recommends libsqlite3-dev && docker-php-ext-install pdo_sqlite && rm -rf /var/lib/apt/lists/*
WORKDIR /var/www/html
COPY . .
RUN printf '<Directory /var/www/html>\nAllowOverride All\n</Directory>\n' > /etc/apache2/conf-available/atenea.conf && a2enconf atenea && printf 'upload_max_filesize=30M\npost_max_size=40M\n' > /usr/local/etc/php/conf.d/uploads.ini && chown -R www-data:www-data data portadas libros
EXPOSE 80
