FROM php:8.4-apache

ENV APACHE_DOCUMENT_ROOT=/var/www/html

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        libcurl4-openssl-dev \
        libfreetype6-dev \
        libjpeg62-turbo-dev \
        libpng-dev \
        libzip-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        bcmath \
        curl \
        gd \
        mbstring \
        pdo_mysql \
        zip \
    && a2enmod rewrite \
    && rm -rf /var/lib/apt/lists/*

COPY docker/000-default.conf /etc/apache2/sites-available/000-default.conf
COPY docker/entrypoint.sh /usr/local/bin/profess0rpay-entrypoint

WORKDIR /var/www/html
COPY . /var/www/html/

RUN chmod +x /usr/local/bin/profess0rpay-entrypoint \
    && mkdir -p /var/lib/profess0rpay /var/www/html/pp-media/storage \
    && chown -R www-data:www-data /var/lib/profess0rpay /var/www/html

ENTRYPOINT ["profess0rpay-entrypoint"]
CMD ["apache2-foreground"]
