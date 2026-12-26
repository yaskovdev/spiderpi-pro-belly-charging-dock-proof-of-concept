#!/usr/bin/env python3
"""Нарезает STL в Bambu Studio и отправляет на Bambu Lab P1S по локальной сети.

    tools/bambu_print.py stl/contact_*_body.stl            # нарезать, загрузить и запустить
    tools/bambu_print.py --dry-run stl/template.stl        # только нарезать, показать время и граммы
    tools/bambu_print.py --status                          # что сейчас делает принтер

Принтер находится сам (рассылка SSDP в локальной сети). Код доступа (Access Code с экрана принтера,
Settings → WLAN) хранится в связке ключей macOS:

    security add-generic-password -U -a bblp -s bambu-printer -w <код>

На принтере должны быть включены LAN Only и Developer Mode. Нужен paho-mqtt: pip3 install paho-mqtt.
Детали уже уложены на стол в STL (виды print_* в .scad), поэтому скрипт их не поворачивает, только расставляет.
"""
import argparse
import ftplib
import json
import os
import socket
import ssl
import struct
import subprocess
import sys
import tempfile
import time
import zipfile

STUDIO = "/Applications/BambuStudio.app/Contents"
PROFILES = f"{STUDIO}/Resources/profiles/BBL"
KEYCHAIN_SERVICE = "bambu-printer"
CACHE_DIR = os.path.expanduser("~/.cache/bambu_print")
CACHE = f"{CACHE_DIR}/printer.json"
# модель P1S в рассылке SSDP
MODELS = {"C12": "Bambu Lab P1S", "C11": "Bambu Lab P1P", "BL-P001": "Bambu Lab X1 Carbon", "N2S": "Bambu Lab A1"}


def discover(timeout=15):
    """Ждёт рассылку принтера на UDP 2021 (раз в несколько секунд)."""
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
    s.bind(("", 2021))
    s.settimeout(1)
    end = time.time() + timeout
    while time.time() < end:
        try:
            data, addr = s.recvfrom(4096)
        except socket.timeout:
            continue
        head = dict(line.split(": ", 1) for line in data.decode(errors="ignore").splitlines() if ": " in line)
        if "bambulab" in head.get("NT", ""):
            printer = {"ip": head.get("Location", addr[0]), "serial": head["USN"],
                       "model": head.get("DevModel.bambu.com"), "name": head.get("DevName.bambu.com")}
            os.makedirs(os.path.dirname(CACHE), exist_ok=True)
            json.dump(printer, open(CACHE, "w"))
            return printer
    if os.path.exists(CACHE):
        printer = json.load(open(CACHE))
        print(f"рассылки принтера не было, беру прошлый адрес {printer['ip']}", flush=True)
        return printer
    sys.exit("принтер не найден в сети: включён ли он и в той же ли он сети?")


def access_code():
    try:
        return subprocess.check_output(["security", "find-generic-password", "-a", "bblp", "-s", KEYCHAIN_SERVICE, "-w"],
                                       stderr=subprocess.DEVNULL).decode().strip()
    except subprocess.CalledProcessError:
        sys.exit(f"нет кода доступа в связке ключей: security add-generic-password -U -a bblp -s {KEYCHAIN_SERVICE} -w <код>")


def tls_context():
    # у принтера самоподписанный сертификат
    ctx = ssl.create_default_context()
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    return ctx


# ---------- нарезка ----------

def load_profiles():
    idx = {}
    for sub in ("machine", "process", "filament"):
        for f in os.listdir(f"{PROFILES}/{sub}"):
            if f.endswith(".json"):
                try:
                    d = json.load(open(f"{PROFILES}/{sub}/{f}"))
                except (json.JSONDecodeError, UnicodeDecodeError):
                    continue
                if "name" in d:
                    idx[(sub, d["name"])] = d
    return idx


def flatten(idx, sub, name):
    """Системные профили наследуют друг друга; CLI Bambu Studio без развёрнутого наследования падает."""
    if (sub, name) not in idx:
        sys.exit(f"нет профиля {sub} «{name}» в {PROFILES}/{sub}")
    d = idx[(sub, name)]
    out = flatten(idx, sub, d["inherits"]) if d.get("inherits") else {}
    # стартовый G-код, смена пластика и т. п. лежат в отдельных шаблонах из "include";
    # без них в G-коде нет загрузки пластика из AMS и сопло печатает пустым
    for inc in d.get("include", []):
        out.update(flatten(idx, sub, inc))
    out.update(d)
    for key in ("inherits", "include", "instantiation"):
        out.pop(key, None)
    return out


def slice_stls(stls, machine, process, filament, plate, overrides, workdir):
    idx = load_profiles()
    paths = []
    for sub, name in (("machine", machine), ("process", process), ("filament", filament)):
        p = f"{workdir}/{sub}.json"
        d = flatten(idx, sub, name)
        if sub == "process":
            # иначе Bambu Studio берёт Cool Plate и греет стол до 35°
            d["curr_bed_type"] = plate
            d.update(overrides)
        json.dump(d, open(p, "w"))
        paths.append(p)
    out = "print.gcode.3mf"
    r = subprocess.run([f"{STUDIO}/MacOS/BambuStudio", "--slice", "0", "--arrange", "1", "--orient", "0",
                        "--load-settings", f"{paths[0]};{paths[1]}", "--load-filaments", paths[2],
                        "--outputdir", workdir, "--export-3mf", out, *stls],
                       cwd=workdir, capture_output=True, text=True)
    res_path = f"{workdir}/result.json"
    res = json.load(open(res_path)) if os.path.exists(res_path) else {}
    if r.returncode != 0 or res.get("return_code", 1) != 0:
        sys.exit(f"нарезка не удалась (код {r.returncode}): {res.get('error_string', r.stderr[-500:])}")
    path = f"{workdir}/{out}"
    with zipfile.ZipFile(path) as z:
        plates = [n for n in z.namelist() if n.startswith("Metadata/plate_") and n.endswith(".gcode")]
        if len(plates) > 1:
            sys.exit(f"детали не поместились на один стол (пластин: {len(plates)}), напечатана была бы только первая. "
                     "Печатайте их отдельными запусками")
        gcode = z.read("Metadata/plate_1.gcode").decode(errors="ignore")
    info = {}
    for line in gcode.splitlines()[:400]:
        if "total estimated time:" in line:
            info["время"] = line.split("total estimated time:")[1].strip()
        if line.startswith("; total filament weight [g]"):
            info["граммы"] = line.split(":")[1].strip()
    return path, info


# ---------- принтер ----------

class ImplicitFTPS(ftplib.FTP_TLS):
    """FTPS принтера: TLS сразу (порт 990), канал данных переиспользует TLS-сессию управляющего."""

    def connect(self, host, port=990, timeout=30):
        self.host, self.port = host, port
        self.sock = self.context.wrap_socket(socket.create_connection((host, port), timeout), server_hostname=host)
        self.af = self.sock.family
        self.file = self.sock.makefile("r", encoding=self.encoding)
        self.welcome = self.getresp()
        return self.welcome

    def ntransfercmd(self, cmd, rest=None):
        conn, size = ftplib.FTP.ntransfercmd(self, cmd, rest)
        if self._prot_p:
            conn = self.context.wrap_socket(conn, server_hostname=self.host, session=self.sock.session)
        return conn, size


    def storbinary(self, cmd, fp, blocksize=65536):
        # принтер не отвечает на закрытие TLS канала данных (unwrap): закрываем сокет без него
        self.voidcmd("TYPE I")
        with self.transfercmd(cmd) as conn:
            while buf := fp.read(blocksize):
                conn.sendall(buf)
        return self.voidresp()


def upload(printer, code, path, name):
    f = ImplicitFTPS(context=tls_context(), timeout=60)
    f.connect(printer["ip"])
    f.login("bblp", code)
    f.prot_p()
    with open(path, "rb") as fh:
        f.storbinary(f"STOR {name}", fh)
    size = f.size(name)
    f.quit()
    if size != os.path.getsize(path):
        sys.exit(f"файл загрузился не целиком: {size} из {os.path.getsize(path)} байт")


class Mqtt:
    def __init__(self, printer, code):
        import paho.mqtt.client as mqtt
        self.sn = printer["serial"]
        self.state = {}
        self.c = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
        self.c.username_pw_set("bblp", code)
        self.c.tls_set_context(tls_context())
        self.c.on_message = self._on_message
        self.c.on_connect = lambda c, u, f, rc, p=None: c.subscribe(f"device/{self.sn}/report")
        self.c.connect(printer["ip"], 8883, 30)
        self.c.loop_start()
        time.sleep(1)
        if not self.c.is_connected():
            sys.exit("принтер не пустил по MQTT: проверьте код доступа и что включены LAN Only и Developer Mode")
        self.send({"pushing": {"sequence_id": "0", "command": "pushall"}})
        for _ in range(20):
            if "gcode_state" in self.state:
                break
            time.sleep(0.5)

    def _on_message(self, c, u, m):
        self.state.update(json.loads(m.payload).get("print", {}))

    def send(self, payload):
        self.c.publish(f"device/{self.sn}/request", json.dumps(payload))

    def trays(self):
        return [(int(a["id"]) * 4 + int(t["id"]), t.get("tray_type"), t.get("tray_sub_brands"), t.get("tray_color"))
                for a in self.state.get("ams", {}).get("ams", []) for t in a.get("tray", []) if t.get("tray_type")]


def snapshot(printer, code, path):
    """Один кадр камеры: TLS на порту 6000, пакет авторизации, затем JPEG с 16-байтным заголовком."""
    auth = struct.pack("<IIII", 0x40, 0x3000, 0, 0) + b"bblp".ljust(32, b"\0") + code.encode().ljust(32, b"\0")
    with tls_context().wrap_socket(socket.create_connection((printer["ip"], 6000), 15),
                                   server_hostname=printer["ip"]) as s:
        s.sendall(auth)

        def rx(n):
            d = b""
            while len(d) < n:
                chunk = s.recv(n - len(d))
                if not chunk:
                    sys.exit("камера закрыла соединение")
                d += chunk
            return d

        img = rx(struct.unpack("<I", rx(16)[:4])[0])
    if not img.startswith(b"\xff\xd8"):
        sys.exit("камера прислала не JPEG")
    os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
    with open(path, "wb") as f:
        f.write(img)
    return path


def watch_first_layer(printer, code, m, path):
    """Ждёт конца первого слоя, следя за ошибками, и снимает стол. True, если ошибок не было."""
    seen_running = False
    while True:
        s = m.state
        if s.get("print_error") or s.get("hms"):
            print(f"ошибка принтера: print_error={s.get('print_error')}, hms={s.get('hms')}")
            snapshot(printer, code, path)
            print(f"кадр: {path}")
            return False
        state = s.get("gcode_state")
        seen_running |= state in ("PREPARE", "RUNNING")
        if seen_running and state not in ("PREPARE", "RUNNING", "PAUSE"):
            print(f"печать закончилась раньше второго слоя: {status(m)}")
            return False
        if state == "RUNNING" and (s.get("layer_num") or 0) >= 2:
            snapshot(printer, code, path)
            print(f"первый слой готов, кадр: {path}")
            return True
        time.sleep(10)


def pick_tray(trays, filament, tray):
    if tray is not None:
        return tray
    want = filament.replace("Bambu ", "").replace("Generic ", "")
    for slot, kind, brand, _ in trays:
        if brand == want:
            return slot
    for slot, kind, brand, _ in trays:
        if kind and want.startswith(kind):
            return slot
    sys.exit(f"в AMS нет «{filament}»: {trays}. Укажите слот: --tray N")


def status(m):
    s = m.state
    return (f"{s.get('gcode_state')}, {s.get('mc_percent')}%, осталось {s.get('mc_remaining_time')} мин, слой "
            f"{s.get('layer_num')}/{s.get('total_layer_num')}, сопло {s.get('nozzle_temper')}°, стол {s.get('bed_temper')}°")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("stl", nargs="*")
    ap.add_argument("--filament", default="Bambu PLA Basic", help="профиль пластика без «@BBL …»")
    ap.add_argument("--process", default="0.20mm Standard", help="профиль печати без «@BBL …»")
    ap.add_argument("--plate", default="Textured PEI Plate",
                    help="пластина: Textured PEI Plate, Hot Plate (гладкая PEI), Cool Plate, Engineering Plate")
    ap.add_argument("--tray", type=int, help="слот AMS 0–3, слева направо (по умолчанию первый с этим пластиком)")
    ap.add_argument("--dry-run", action="store_true", help="только нарезать")
    ap.add_argument("--no-start", action="store_true", help="загрузить на принтер, но не запускать")
    ap.add_argument("--status", action="store_true", help="показать состояние принтера и выйти")
    ap.add_argument("--set", action="append", default=[], metavar="КЛЮЧ=ЗНАЧЕНИЕ",
                    help="переопределить настройку профиля печати, например sparse_infill_density=100%%")
    ap.add_argument("--level", action="store_true",
                    help="выровнять стол перед печатью (по умолчанию выключено: стол уже выровнен раньше)")
    ap.add_argument("--stop", action="store_true", help="остановить текущую печать и выйти")
    ap.add_argument("--watch", action="store_true", help="после запуска следить до конца печати")
    ap.add_argument("--first-layer", action="store_true",
                    help="дождаться конца первого слоя и снять стол камерой (можно и для уже идущей печати)")
    ap.add_argument("--snapshot", nargs="?", const=f"{CACHE_DIR}/snapshot.jpg", metavar="ФАЙЛ",
                    help="снять кадр камерой и выйти (по умолчанию %(const)s)")
    ap.add_argument("--keep", help="сохранить нарезанный .gcode.3mf сюда")
    a = ap.parse_args()

    printer = None if a.dry_run else discover()
    code = None if a.dry_run else access_code()
    m = None if a.dry_run else Mqtt(printer, code)
    if a.status:
        print(f"{printer['name']} ({printer['ip']}): {status(m)}")
        print("AMS:", m.trays())
        return
    if a.snapshot:
        print(f"кадр: {snapshot(printer, code, a.snapshot)}")
        return
    if a.first_layer and not a.stl:
        sys.exit(0 if watch_first_layer(printer, code, m, f"{CACHE_DIR}/first_layer.jpg") else 1)
    if a.stop:
        m.send({"print": {"sequence_id": "0", "command": "stop", "param": ""}})
        for _ in range(30):
            time.sleep(1)
            if m.state.get("gcode_state") not in ("PREPARE", "RUNNING", "PAUSE"):
                break
        print(f"остановлено: {status(m)}")
        return
    if not a.stl:
        ap.error("укажите STL")

    model = MODELS.get(printer["model"], "Bambu Lab P1S") if printer else "Bambu Lab P1S"
    nozzle = m.state.get("nozzle_diameter", "0.4") if m else "0.4"
    # P1S печатает профилями X1C: они в Bambu Studio общие
    process_printer = "X1C" if model in ("Bambu Lab P1S", "Bambu Lab P1P", "Bambu Lab X1 Carbon") else "A1"
    suffix = "" if nozzle == "0.4" else f" {nozzle} nozzle"
    with tempfile.TemporaryDirectory() as wd:
        # у пластика бывает профиль под сам принтер (… @BBL P1S 0.4 nozzle) с его заводскими температурами
        short = model.removeprefix("Bambu Lab ")
        own = f"{a.filament} @BBL {short} {nozzle} nozzle"
        filament = own if os.path.exists(f"{PROFILES}/filament/{own}.json") else f"{a.filament} @BBL {process_printer}{suffix}"
        path, info = slice_stls([os.path.abspath(p) for p in a.stl], f"{model} {nozzle} nozzle",
                                f"{a.process} @BBL {process_printer}", filament, a.plate, dict(kv.split("=", 1) for kv in a.set), wd)
        print(f"профили: {model} {nozzle} nozzle; {a.process} @BBL {process_printer}; {filament}")
        print(f"нарезано: {', '.join(os.path.basename(p) for p in a.stl)} — {info.get('время')}, {info.get('граммы')} г")
        if a.keep:
            subprocess.run(["cp", path, a.keep], check=True)
        if a.dry_run:
            return
        if m.state.get("gcode_state") not in ("IDLE", "FINISH", "FAILED"):
            sys.exit(f"принтер занят: {status(m)}")
        name = time.strftime("agent_%Y%m%d_%H%M%S.gcode.3mf")
        upload(printer, code, path, name)
        print(f"загружено на принтер: {name}")
    if a.no_start:
        return
    trays = m.trays()
    slot = pick_tray(trays, a.filament, a.tray)
    m.send({"print": {"sequence_id": "0", "command": "project_file", "param": "Metadata/plate_1.gcode",
                      "url": f"ftp:///{name}", "subtask_name": name.removesuffix(".gcode.3mf"), "md5": "",
                      "project_id": "0", "profile_id": "0", "task_id": "0", "subtask_id": "0",
                      "timelapse": False, "bed_type": "auto", "bed_levelling": a.level, "flow_cali": False,
                      "vibration_cali": False, "layer_inspect": False,
                      "use_ams": bool(trays), "ams_mapping": [slot] if trays else []}})
    for _ in range(60):
        time.sleep(1)
        if m.state.get("gcode_state") in ("PREPARE", "RUNNING"):
            break
    print(f"запущено, слот AMS {slot}: {status(m)}")
    if a.first_layer and not watch_first_layer(printer, code, m, f"{CACHE_DIR}/first_layer.jpg"):
        sys.exit(1)
    while a.watch and m.state.get("gcode_state") in ("PREPARE", "RUNNING", "PAUSE"):
        time.sleep(30)
        print(status(m), flush=True)


if __name__ == "__main__":
    main()
