# Chat Service

## Descripción

Servicio encargado de la gestión de mensajes asociados a un match.

## Tecnologías utilizadas

-   Ruby on Rails
-   SQL Server

## Arquitectura

Este servicio forma parte de una arquitectura de microservicios. Se
comunica con otros servicios mediante HTTP (REST) y gRPC según el caso,
y se encuentra desacoplado del resto de componentes.

## Despliegue

### Requisitos

-   Docker instalado
-   Red Docker creada:

``` bash
docker network create micro_net
```

### Construcción de la imagen

``` bash
docker build -t chat_service .
```

### Ejecución del contenedor

``` bash
docker run -d --name chat_service --network micro_net -p 3003:3000 chat_service
```

## Endpoints

-   GET /messages

## Ejemplos de uso

``` bash
curl "http://localhost:4001/messages?match_id=1"
```

## Flujo dentro del sistema

Recibe solicitudes desde Matching Service para crear mensajes
automáticamente.
