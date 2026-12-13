FROM haproxy:2.0.5
RUN if [ -f /etc/apt/sources.list ] && grep -q bullseye /etc/apt/sources.list; then sed -i "s#http://deb.debian.org#http://archive.debian.org#g; s#http://security.debian.org#http://archive.debian.org#g" /etc/apt/sources.list; fi  # bullseye EOL: use archive.debian.org

RUN echo "deb [trusted=yes] http://archive.debian.org/debian/ buster main" > /etc/apt/sources.list && \
    echo "deb [trusted=yes] http://archive.debian.org/debian-security/ buster/updates main" >> /etc/apt/sources.list

RUN apt-get update && apt-get install -y curl 

COPY haproxy.cfg /usr/local/etc/haproxy/haproxy.cfg