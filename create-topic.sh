#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <topic-name> [partitions] [replication-factor]"
  exit 1
fi

TOPIC="$1"
PARTITIONS="${2:-1}"
REPLICATION="${3:-1}"

docker exec kafka-private-node /opt/kafka/bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --create \
  --topic "$TOPIC" \
  --partitions "$PARTITIONS" \
  --replication-factor "$REPLICATION"
