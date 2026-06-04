# Gazella RabbitMQ #

Este pequeño repositorio contiene la cola de mensajes del sistema de publicación de articulos y voluntariado **Gazella**.

## Desplegando la cola de mensajes ###

Antes de desplegar la cola de mensajes, asegurese de crear un archivo .env, tome como referencia *env.example*.

Luego de guardar el archivo, levante el contenedor de RabbitMQ:

```bash
docker compose up --build
```
