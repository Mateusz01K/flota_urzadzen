"""Simulator tests: python -m unittest discover simulator"""

import json
import random
import threading
import unittest
from http.server import BaseHTTPRequestHandler, HTTPServer

from simulator import DEFAULT_DEVICES, SimulatedDevice, describe, load_devices, send


def device(scenario: str = "normal") -> SimulatedDevice:
    return SimulatedDevice("AUT-T", "key", scenario, 2.0, 8.0)


class StepTest(unittest.TestCase):
    def test_reading_has_api_format(self):
        payload = device().step(random.Random(1))
        self.assertEqual(
            set(payload),
            {"serialNumber", "apiKey", "temperature", "stockPercent", "doorOpen", "errorCode"},
        )

    def test_normal_keeps_temperature_and_stock_in_range(self):
        d, rng = device(), random.Random(2)
        for _ in range(500):
            p = d.step(rng)
            self.assertTrue(0 <= p["stockPercent"] <= 100)
            if not p["doorOpen"]:
                self.assertTrue(0 < p["temperature"] < 11, p)

    def test_cooling_failure_exceeds_maximum(self):
        d, rng = device("cooling_failure"), random.Random(3)
        temps = [d.step(rng)["temperature"] for _ in range(80)]
        self.assertGreater(max(temps), 8.0)

    def test_heavy_traffic_runs_out_of_stock(self):
        d, rng = device("heavy_traffic"), random.Random(4)
        stocks = [d.step(rng)["stockPercent"] for _ in range(300)]
        self.assertEqual(stocks[-1], 0)

    def test_normal_refills_stock(self):
        d, rng = device(), random.Random(5)
        d.stock = 10
        stocks = [d.step(rng)["stockPercent"] for _ in range(100)]
        self.assertIn(100, stocks)

    def test_flaky_connection_is_silent_part_of_the_time(self):
        d, rng = device("flaky_connection"), random.Random(6)
        silent = []
        for _ in range(120):
            d.step(rng)
            silent.append(d.is_silent())
        self.assertEqual(silent.count(True), 50)


class DevicesFileTest(unittest.TestCase):
    def test_devices_file_matches_demo_data(self):
        devices = load_devices(DEFAULT_DEVICES)
        self.assertEqual(len(devices), 6)
        for d in devices:
            self.assertEqual(d.api_key, "demo-key-" + d.serial_number)
            self.assertLess(d.min_temperature, d.max_temperature)


class _FakeServer(BaseHTTPRequestHandler):
    received = []

    def do_POST(self):
        body = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
        _FakeServer.received.append(body)
        status = 200 if body["apiKey"] == "good" else 401
        answer = {"status": "online", "newAlerts": []} if status == 200 else {"error": "wrong key"}
        data = json.dumps(answer).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def log_message(self, *args):
        pass


class SendTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = HTTPServer(("127.0.0.1", 0), _FakeServer)
        cls.url = "http://127.0.0.1:{}/api/telemetry".format(cls.server.server_port)
        threading.Thread(target=cls.server.serve_forever, daemon=True).start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()

    def test_sends_json_and_reads_response(self):
        payload = device().step(random.Random(7))
        payload["apiKey"] = "good"
        response = send(self.url, payload)
        self.assertEqual(response["status"], "online")
        self.assertEqual(_FakeServer.received[-1]["serialNumber"], "AUT-T")
        self.assertIn("-> online", describe(payload, response))

    def test_wrong_key_gives_readable_error(self):
        payload = device().step(random.Random(8))
        payload["apiKey"] = "bad"
        response = send(self.url, payload)
        self.assertEqual(response["error"], "HTTP 401: wrong key")

    def test_no_server(self):
        response = send("http://127.0.0.1:9/api/telemetry", device().step(random.Random(9)), timeout=1)
        self.assertIn("server unavailable", response["error"])


if __name__ == "__main__":
    unittest.main()
