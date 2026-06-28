#!/bin/bash

docker exec kafka-private-node /opt/kafka/bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --list
