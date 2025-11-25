FROM jenkins/jenkins:jdk21


ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"

#copiamos el archivo (plugins.txt) en dicha ruta (/usr/share/jenkins/ref/plugins.txt))
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
#copiamos el script para que usemos el bash deuna
COPY install-plugins.sh /usr/local/bin/install-plugins.sh

USER root

RUN chmod +x /usr/local/bin/install-plugins.sh
RUN /usr/local/bin/install-plugins.sh /usr/share/jenkins/ref/plugins.txt

EXPOSE 8080 5000