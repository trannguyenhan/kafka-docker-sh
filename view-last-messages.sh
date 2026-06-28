#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <topic-name> [n]"
  echo "  n: number of last messages to show (default: 1)"
  exit 1
fi

TOPIC="$1"
N="${2:-1}"

docker exec kafka-private-node /opt/kafka/bin/kafka-console-consumer.sh \
  --bootstrap-server localhost:9092 \
  --topic "$TOPIC" \
  --from-beginning \
  --timeout-ms 3000 2>/dev/null | tail -"$N"
