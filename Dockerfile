# Paso 1: Compilar la aplicación con Maven
FROM maven:3.8.5-openjdk-17 AS build

# Copiamos todo el contenido del repositorio
COPY . .

# 🚨 CORRECCIÓN: Si tus archivos están dentro de una subcarpeta, nos movemos a ella antes de compilar.
# Si tu carpeta se llama diferente (ej. 'Portafolio'), cambia 'Portafolio-1.0' por ese nombre.
WORKDIR /Semana08

# Compilamos el proyecto
RUN mvn clean package -DskipTests

# Paso 2: Correr la aplicación en Tomcat
FROM tomcat:10.1-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*

# Copiamos el archivo .war generado (apuntando a la ruta del WORKDIR)
COPY --from=build /Portafolio-1.0/target/Portafolio-1.0.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]