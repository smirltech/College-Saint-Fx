
FROM jkaninda/nginx-php-fpm:8.4

WORKDIR /var/www/html


COPY composer.json composer.lock ./

# Installer les dépendances de production
RUN composer install \
    --no-dev \
    --no-scripts \
    --no-autoloader \
    --prefer-dist \
    --no-interaction

COPY . .


RUN mkdir -p \
    storage/framework/cache/data \
    storage/framework/sessions \
    storage/framework/views \
    storage/logs \
    bootstrap/cache \
    && chown -R www-data:www-data storage bootstrap/cache \
    && chmod -R 775 storage bootstrap/cache


RUN composer dump-autoload \
    --optimize \
    --no-dev \
    --no-interaction


ENV APP_ENV=production \
    APP_DEBUG=false \
    LOG_CHANNEL=stderr \
    CACHE_STORE=file \
    SESSION_DRIVER=file \
    QUEUE_CONNECTION=sync

# Port HTTP
EXPOSE 80
