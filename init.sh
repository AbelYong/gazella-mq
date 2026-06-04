#!/bin/sh

rabbitmq-server &

rabbitmqctl wait /var/lib/rabbitmq/mnesia/rabbit@$HOSTNAME.pid

rabbitmqctl add_user "api_gazella" "JZm35]09rS4w"

rabbitmqctl add_vhost /gazella

rabbitmqctl set_permissions -p "/gazella" "api_gazella" ".*" ".*" ".*"

tail -f /var/log/rabbitmq/*.log &
wait
