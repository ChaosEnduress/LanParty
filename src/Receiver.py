import paho.mqtt.client as mqtt
import psycopg2
import os

db = psycopg2.connect(dbname="lanparty_learn", user="postgres",
                      password=os.environ["DB_PASSWORD"], host="localhost")
db.autocommit = True   # save each insert immediately

def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("lanparty/#")

def on_message(client, userdata, msg):
    try:
        code = msg.topic.split("/")[1]        # "lanparty/pc1-cpu" -> "pc1-cpu"
        temp = float(msg.payload.decode())    # bytes -> text -> number
        with db.cursor() as cur:
            cur.execute(
                "INSERT INTO readings (sensor_id, temperature_c) "
                "SELECT sensor_id, %s FROM sensors WHERE code = %s",
                (temp, code))
            print(code, temp, "saved" if cur.rowcount else "unknown sensor")
    except Exception as e:
        print("Skipped:", msg.topic, e)

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
client.on_connect = on_connect
client.on_message = on_message
client.connect("localhost", 1883)
client.loop_forever()