##COPY spring-mvc-war/target/spring-mvc-war-1.0.0.war
## -----------------------------
## Stage 1: Base Image
## -----------------------------
FROM tomcat:9-jdk17
## Install Nginx & Supervisor
RUN apt-get update && \
    apt-get install -y nginx supervisor && \
    rm -rf /var/lib/apt/lists/*
## Remove default Tomcat apps
RUN rm -rf /usr/local/tomcat/webapps/*
## Copy WAR file from target folder
COPY myapp/target/myapp.war /usr/local/tomcat/webapps/ROOT.war
## Expose ports
EXPOSE 80 8080
## Create Supervisor configuration directory
RUN mkdir -p /etc/supervisor/conf.d
## -----------------------------
## Supervisor File
## -----------------------------
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
## Start Supervisor (this starts Tomcat + Nginx)
CMD ["supervisord", "-n"]
##

