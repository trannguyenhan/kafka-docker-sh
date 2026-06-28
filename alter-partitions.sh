#!/bin/bash

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Usage: $0 <topic-name> <partitions>"
  exit 1
fi

TOPIC="$1"
PARTITIONS="$2"

docker exec kafka-private-node /opt/kafka/bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --alter \
  --topic "$TOPIC" \
  --partitions "$PARTITIONS"
