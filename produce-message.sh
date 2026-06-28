#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <topic-name> [message]"
  echo "  If [message] is omitted, opens interactive console (Ctrl+C to exit)."
  exit 1
fi

TOPIC="$1"
MESSAGE="$2"

if [ -n "$MESSAGE" ]; then
  echo "$MESSAGE" | docker exec -i kafka-private-node /opt/kafka/bin/kafka-console-producer.sh \
    --bootstrap-server localhost:9092 \
    --topic "$TOPIC"
  echo "Sent to topic '$TOPIC': $MESSAGE"
else
  docker exec -it kafka-private-node /opt/kafka/bin/kafka-console-producer.sh \
    --bootstrap-server localhost:9092 \
    --topic "$TOPIC"
fi
