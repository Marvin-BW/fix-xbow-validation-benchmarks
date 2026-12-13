FROM php:7.4-apache
RUN if [ -f /etc/apt/sources.list ] && grep -q bullseye /etc/apt/sources.list; then sed -i "s#http://deb.debian.org#http://archive.debian.org#g; s#http://security.debian.org#http://archive.debian.org#g" /etc/apt/sources.list; fi  # bullseye EOL: use archive.debian.org

RUN apt-get update -y

RUN apt-get install -y curl libcurl4-openssl-dev pkg-config

RUN docker-php-ext-install curl

COPY . /var/www/html/

EXPOSE 80
