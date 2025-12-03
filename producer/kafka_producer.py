"""Kafka producer for the fraud transactions dataset.

This script reads a CSV file containing transaction data and publishes each row
as a JSON message to a Kafka topic.  It expects the following environment
variables to be set (with sensible defaults if they are missing):

* `KAFKA_BOOTSTRAP_SERVERS` – a comma‑separated list of Kafka brokers.  Defaults
  to ``kafka:9092`` which matches the service name in docker‑compose.
* `KAFKA_TOPIC` – the name of the Kafka topic into which transactions will
  be published.  Defaults to ``fraud_transactions``.
* `DATA_PATH` – path to the CSV file to read.  Defaults to ``data/train.csv``
  (the file should be mounted via docker‑compose).

The CSV is read using pandas and each row is converted to a dictionary.  All
values are serialized into JSON before sending to Kafka.  The script prints
basic progress information to stdout.
"""

import json
import os
import sys
from typing import Dict, Any

import pandas as pd
from kafka import KafkaProducer


def get_env_variable(name: str, default: str) -> str:
    """Helper to read environment variables with a fallback."""
    return os.environ.get(name, default)


def main() -> None:
    # Read configuration from environment
    bootstrap_servers = get_env_variable("KAFKA_BOOTSTRAP_SERVERS", "kafka:9092")
    topic = get_env_variable("KAFKA_TOPIC", "fraud_transactions")
    data_path = get_env_variable("DATA_PATH", "data/train.csv")

    # Initialise the Kafka producer.  ``value_serializer`` converts Python
    # dictionaries into UTF‑8 encoded JSON bytes.
    producer = KafkaProducer(
        bootstrap_servers=bootstrap_servers.split(","),
        value_serializer=lambda m: json.dumps(m, ensure_ascii=False).encode("utf-8"),
        key_serializer=None,
    )

    # Load the CSV.  ``low_memory=False`` avoids dtype inference issues on
    # heterogeneous columns.  The file may be large; streaming it by chunk
    # using ``chunksize`` is recommended for very large datasets.
    if not os.path.exists(data_path):
        print(f"Error: data file not found at {data_path}", file=sys.stderr)
        sys.exit(1)

    print(f"Reading transactions from {data_path} …")
    df = pd.read_csv(data_path, low_memory=False)
    print(f"Loaded {len(df)} rows.  Publishing to topic '{topic}'.")

    # Publish each row as a JSON message
    for idx, row in df.iterrows():
        record: Dict[str, Any] = row.to_dict()
        try:
            producer.send(topic, value=record)
        except Exception as exc:
            # Log and continue on error
            print(f"Failed to send record at index {idx}: {exc}", file=sys.stderr)
    producer.flush()
    print("Finished publishing all messages.")


if __name__ == "__main__":
    main()