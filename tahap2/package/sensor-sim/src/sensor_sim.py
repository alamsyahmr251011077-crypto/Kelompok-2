#!/usr/bin/env python3
"""Simulator sensor IoT Gateway - Kelompok 2 - token 002."""
import json
import os
import random
import time

import paho.mqtt.client as mqtt

TOKEN = os.environ.get("IOTGW_TOKEN", "002")
HOST = os.environ.get("MQTT_HOST", "127.0.0.1")
PORT = int(os.environ.get("MQTT_PORT", "1883"))
INTERVAL = float(os.environ.get("SENSOR_INTERVAL", "5"))
TOPIC = "iotgw/sensor/dht"


def make_client():
    try:  # paho-mqtt >= 2.0
        return mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="sensor-sim")
    except AttributeError:  # paho-mqtt 1.x
        return mqtt.Client(client_id="sensor-sim")


def main():
    client = make_client()
    while True:
        try:
            client.connect(HOST, PORT, keepalive=30)
            break
        except OSError:
            print("broker belum siap, coba lagi...", flush=True)
            time.sleep(2)
    client.loop_start()
    while True:
        data = {
            "token": TOKEN,
            "sensor": "dht-sim",
            "temp_c": round(random.uniform(24.0, 32.0), 1),
            "humidity": round(random.uniform(50.0, 80.0), 1),
            "ts": int(time.time()),
        }
        client.publish(TOPIC, json.dumps(data))
        print("publish", TOPIC, data, flush=True)
        time.sleep(INTERVAL)


if __name__ == "__main__":
    main()
