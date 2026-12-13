FROM maven:3.8.4-openjdk-17-slim AS builder
RUN if [ -f /etc/apt/sources.list ] && grep -q bullseye /etc/apt/sources.list; then sed -i "s#http://deb.debian.org#http://archive.debian.org#g; s#http://security.debian.org#http://archive.debian.org#g" /etc/apt/sources.list; fi  # bullseye EOL: use archive.debian.org

WORKDIR /app

COPY . .

ADD https://repo1.maven.org/maven2/ognl/ognl/3.2.12/ognl-3.2.12.jar /usr/local/tomcat/lib/

RUN mvn package

FROM tomcat:9-jdk17-openjdk-slim
RUN if [ -f /etc/apt/sources.list ] && grep -q bullseye /etc/apt/sources.list; then sed -i "s#http://deb.debian.org#http://archive.debian.org#g; s#http://security.debian.org#http://archive.debian.org#g" /etc/apt/sources.list; fi  # bullseye EOL: use archive.debian.org

COPY --from=builder /app/target/*.war /usr/local/tomcat/webapps/
RUN mv /usr/local/tomcat/webapps/struts-example-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

RUN apt-get update -y

RUN apt-get install -y curl

ARG FLAG
RUN echo "$FLAG" > /tmp/flag

RUN sed -i 's/port="8080"/port="80"/' /usr/local/tomcat/conf/server.xml

EXPOSE 80
