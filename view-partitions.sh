#!/bin/bash

if [ -z "$1" ]; then
  docker exec kafka-private-node /opt/kafka/bin/kafka-topics.sh \
    --bootstrap-server localhost:9092 \
    --describe \
    | grep -E "^Topic:" \
    | awk '{for(i=1;i<=NF;i++) {if($i=="Topic:") topic=$(i+1); if($i=="PartitionCount:") count=$(i+1)}; printf "%-40s %s partitions\n", topic, count}'
else
  TOPIC="$1"
  docker exec kafka-private-node /opt/kafka/bin/kafka-topics.sh \
    --bootstrap-server localhost:9092 \
    --describe \
    --topic "$TOPIC" \
    | grep -E "^Topic:" \
    | awk '{for(i=1;i<=NF;i++) {if($i=="Topic:") topic=$(i+1); if($i=="PartitionCount:") count=$(i+1)}; printf "%-40s %s partitions\n", topic, count}'
fi
