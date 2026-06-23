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

# Copiamos el archivo .war generado apuntando a la ruta correcta
# ⚠️ NOTA: Si tu archivo .war no se llama 'Portafolio-1.0.war', cámbialo aquí abajo por su nombre real
COPY --from=build /app/Semana08/target/Portafolio-1.0.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]