FROM tomcat:9.0-jdk21

RUN rm -rf /usr/local/tomcat/webapps/*

RUN sed -i 's/port="8005"/port="-1"/g' /usr/local/tomcat/conf/server.xml

COPY StudentManagementSystem.war /usr/local/tomcat/webapps/ROOT.war

ENV PORT=8080

EXPOSE 8080

CMD ["catalina.sh", "run"]
