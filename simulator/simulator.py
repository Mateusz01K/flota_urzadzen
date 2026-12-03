"""Vending machine fleet simulator.

Pretends to be the controllers inside the machines: every few seconds each machine
sends a reading (temperature, stock, door, error code) to the server's POST /api/telemetry.

Scenarios ("scenario" field in devices.json):
  normal            - temperature in range, slow sales, from time to time
                      a technician opens the door and refills the stock
  cooling_failure   - after about 40 s the cooling stops and the temperature
                      rises above the range
  heavy_traffic     - fast sales, the stock runs out, nobody refills it
  flaky_connection  - the device goes silent for about 100 s now and then
                      (the server marks it as offline)

Standard library only, runs on Python 3.9+.

Examples:
  python simulator.py
  python simulator.py --interval 1 --url http://localhost:8182/api/telemetry
  python simulator.py --dry-run --rounds 5      # no server, prints JSON
"""

import argparse
import json
import random
import sys
import time
import urllib.error
import urllib.request
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Optional

DEFAULT_URL = "http://localhost:8182/api/telemetry"
DEFAULT_DEVICES = Path(__file__).with_name("devices.json")

LOW_STOCK = 20
REFILL_DOOR_TICKS = 4


@dataclass
class SimulatedDevice:
    serial_number: str
    api_key: str
    scenario: str
    min_temperature: float
    max_temperature: float
    temperature: float = 0.0
    stock: float = 100.0
    door_open_ticks: int = 0
    error_ticks: int = 0
    tick: int = 0

    def __post_init__(self) -> None:
        if not self.temperature:
            self.temperature = self.target_temperature()

    def target_temperature(self) -> float:
        middle = (self.min_temperature + self.max_temperature) / 2
        if self.scenario == "cooling_failure" and self.tick > 20:
            return self.max_temperature + 6
        return middle

    def is_silent(self) -> bool:
        """Whether the device sends nothing in this round (no power or network)."""
        if self.scenario != "flaky_connection":
            return False
        # 120-round cycle: 70 rounds online, 50 silent.
        return self.tick % 120 >= 70

    def step(self, rng: random.Random) -> Dict[str, object]:
        """One simulation round. Returns a reading in the API format."""
        self.tick += 1

        # Temperature moves towards the target, with sensor noise. An open door warms it up.
        target = self.target_temperature()
        self.temperature += (target - self.temperature) * 0.08 + rng.gauss(0, 0.12)
        if self.door_open_ticks > 0:
            self.temperature += 0.35

        # Sales.
        sales = 2.5 if self.scenario == "heavy_traffic" else 0.6
        if self.door_open_ticks == 0 and rng.random() < 0.5:
            self.stock = max(0.0, self.stock - rng.uniform(0, sales))

        # Technician: opens the door, and the machine is full when it closes.
        if self.door_open_ticks > 0:
            self.door_open_ticks -= 1
            if self.door_open_ticks == 0:
                self.stock = 100.0
        elif (
            self.scenario != "heavy_traffic"
            and self.stock < LOW_STOCK
            and rng.random() < 0.15
        ):
            self.door_open_ticks = REFILL_DOOR_TICKS

        # Rare dispenser error that lasts a few rounds.
        if self.error_ticks > 0:
            self.error_ticks -= 1
        elif rng.random() < 0.004:
            self.error_ticks = 6

        return {
            "serialNumber": self.serial_number,
            "apiKey": self.api_key,
            "temperature": round(self.temperature, 2),
            "stockPercent": round(self.stock),
            "doorOpen": self.door_open_ticks > 0,
            "errorCode": "E12" if self.error_ticks > 0 else None,
        }


def load_devices(path: Path) -> List[SimulatedDevice]:
    with path.open(encoding="utf-8") as f:
        raw = json.load(f)
    return [
        SimulatedDevice(
            serial_number=d["serialNumber"],
            api_key=d["apiKey"],
            scenario=d.get("scenario", "normal"),
            min_temperature=float(d["minTemperature"]),
            max_temperature=float(d["maxTemperature"]),
        )
        for d in raw
    ]


def send(url: str, payload: Dict[str, object], timeout: float = 5.0) -> Dict[str, object]:
    """Sends a reading. Returns the server response or {"error": ...}."""
    request = urllib.request.Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    try:
        with urllib.request.urlopen(request, timeout=timeout) as response:
            return json.loads(response.read().decode("utf-8"))
    except urllib.error.HTTPError as e:
        try:
            body = json.loads(e.read().decode("utf-8"))
        except ValueError:
            body = {}
        return {"error": "HTTP {}: {}".format(e.code, body.get("error", e.reason))}
    except (urllib.error.URLError, OSError) as e:
        return {"error": "server unavailable ({})".format(getattr(e, "reason", e))}


def describe(payload: Dict[str, object], response: Optional[Dict[str, object]]) -> str:
    door = " door open" if payload["doorOpen"] else ""
    error = " error {}".format(payload["errorCode"]) if payload["errorCode"] else ""
    line = "{:<8} {:>6.1f} °C  stock {:>3}%{}{}".format(
        payload["serialNumber"],
        payload["temperature"],
        payload["stockPercent"],
        door,
        error,
    )
    if response is None:
        return line
    if "error" in response:
        return "{}  -> {}".format(line, response["error"])
    alerts = response.get("newAlerts") or []
    suffix = "  new alerts: {}".format(", ".join(alerts)) if alerts else ""
    return "{}  -> {}{}".format(line, response.get("status"), suffix)


def run(args: argparse.Namespace) -> None:
    rng = random.Random(args.seed)
    devices = load_devices(args.devices)
    print("Simulator: {} devices, every {} s -> {}".format(
        len(devices), args.interval, "dry run, nothing is sent" if args.dry_run else args.url))

    round_no = 0
    while args.rounds is None or round_no < args.rounds:
        round_no += 1
        stamp = datetime.now().strftime("%H:%M:%S")
        for device in devices:
            payload = device.step(rng)
            if device.is_silent():
                print("[{}] {:<8} (silent - simulated network loss)".format(
                    stamp, device.serial_number))
                continue
            if args.dry_run:
                print("[{}] {}".format(stamp, json.dumps(payload, ensure_ascii=False)))
                continue
            print("[{}] {}".format(stamp, describe(payload, send(args.url, payload))))
        if args.rounds is None or round_no < args.rounds:
            time.sleep(args.interval)


def parse_args(argv: Optional[List[str]] = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Vending machine fleet simulator")
    parser.add_argument("--url", default=DEFAULT_URL, help="POST /api/telemetry URL")
    parser.add_argument("--devices", type=Path, default=DEFAULT_DEVICES,
                        help="file with the device list (default: devices.json)")
    parser.add_argument("--interval", type=float, default=2.0,
                        help="seconds between rounds (default: 2)")
    parser.add_argument("--rounds", type=int, default=None,
                        help="number of rounds (default: run forever)")
    parser.add_argument("--seed", type=int, default=None,
                        help="random seed, to repeat a run")
    parser.add_argument("--dry-run", action="store_true",
                        help="do not send, only print the readings")
    return parser.parse_args(argv)


if __name__ == "__main__":
    # UTF-8 output in the Windows console (the °C sign, Polish error messages from the server).
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    try:
        run(parse_args())
    except KeyboardInterrupt:
        print("\nStopped.")
