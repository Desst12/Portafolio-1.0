# Paso 1: Compilar la aplicación con Maven
FROM maven:3.8.5-openjdk-17 AS build

# Creamos y nos movemos a la carpeta de trabajo dentro del contenedor
WORKDIR /app

# Copiamos todo lo que subiste a GitHub dentro de esa carpeta
COPY . .

# Nos movemos específicamente a la carpeta donde está tu proyecto Java con el pom.xml
WORKDIR /app/Semana08

# Ahora sí, compilamos desde esa carpeta
RUN mvn clean package -DskipTests

# Paso 2: Correr la aplicación en Tomcat
FROM tomcat:10.1-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*

# 🚀 TRUCO INTERNADO: Copia CUALQUIER archivo .war que encuentre en la carpeta target
COPY --from=build /app/Semana08/target/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]