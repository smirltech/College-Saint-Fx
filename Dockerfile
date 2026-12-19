
FROM jkaninda/nginx-php-fpm:8.3

WORKDIR /var/www/html

 
COPY composer.json composer.lock ./

 
RUN composer install \
    --no-dev \
    --no-scripts \
    --no-autoloader \
    --prefer-dist \
    --no-interaction \
    --no-progress

 
COPY . .
 
RUN mkdir -p \
    storage/framework/cache/data \
    storage/framework/sessions \
    storage/framework/views \
    storage/logs \
    bootstrap/cache

 
RUN chown -R www-data:www-data \
    storage \
    bootstrap/cache \
    && chmod -R 775 storage bootstrap/cache
 
RUN composer dump-autoload \
    --no-dev \
    --optimize \
    --no-interaction


RUN composer clear-cache
 
ENV APP_ENV=production \
    APP_DEBUG=false \
    LOG_CHANNEL=stderr \
    CACHE_STORE=file \
    SESSION_DRIVER=file \
    QUEUE_CONNECTION=sync

EXPOSE 80
