FROM rabbitmq:3-management-alpine

# Copiar el script de inicialización
COPY init.sh /usr/local/bin/init.sh

# Dar permisos de ejecución
RUN chmod +x /usr/local/bin/init.sh

# Cambiar el punto de entrada al script
CMD ["/usr/local/bin/init.sh"]

# Default ports
# 5672: Message communication port (AMQP)
# 15672: Web administration port
EXPOSE 5672 15672
