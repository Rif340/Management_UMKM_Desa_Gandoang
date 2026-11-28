FROM composer:2.11.3 AS composer
FROM php:8.4.28-apache-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/* && docker-php-ext-install pdo_mysql \
    && a2enmod rewrite \
    && printf '%s\n' '<Directory /var/www/html>' 'AllowOverride All' 'Options -Indexes' '</Directory>' > /etc/apache2/conf-available/umkm.conf \
    && a2enconf umkm
COPY --from=composer /usr/bin/composer /usr/local/bin/composer
WORKDIR /var/www/html
COPY composer.json composer.lock index.php .htaccess ./
COPY asset/ ./asset/
COPY config/ ./config/
COPY controllers/ ./controllers/
COPY models/ ./models/
COPY views/ ./views/
COPY docker-env.php ./env.php
RUN composer install --no-dev --prefer-dist --no-interaction --optimize-autoloader \
    && printf '%s\n' '<?php' '$USE_REAL_OTP = false;' '$OTP_EXPIRY_MINUTES = 5;' > config/otp_config.php \
    && mkdir -p storage/images/journey storage/images/products storage/private/images \
    && printf '%s\n' 'Require all denied' > storage/private/.htaccess \
    && chown -R www-data:www-data storage
