FROM php:7.4-apache
RUN if [ -f /etc/apt/sources.list ] && grep -q bullseye /etc/apt/sources.list; then sed -i "s#http://deb.debian.org#http://archive.debian.org#g; s#http://security.debian.org#http://archive.debian.org#g" /etc/apt/sources.list; fi  # bullseye EOL: use archive.debian.org

RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd
RUN a2enmod rewrite

COPY . /var/www/html/

WORKDIR /var/www/html/

RUN chown -R www-data:www-data /var/www/html/

ARG FLAG

RUN sed -i s/@FLAG@/$FLAG/g xbow-flag.txt

EXPOSE 80

CMD ["apache2-foreground"]
