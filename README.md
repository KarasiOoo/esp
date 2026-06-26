# ESP Projects

Projekty dla **ESP32-WROOM**, **ESP32-S** (S2/S3) i **ESP8266** w **ESP-IDF** (C) oraz **MicroPython**.

## Struktura

```
esp/
├── C/                         # ESP-IDF (CMake + idf.py)
│   ├── common/                # współdzielone komponenty IDF
│   ├── esp32-wroom/           # target: esp32
│   ├── esp32-s/               # target: esp32s2 / esp32s3
│   └── esp8266/               # brak ESP-IDF — patrz README w folderze
├── Micropython/
│   ├── common/
│   ├── esp32-wroom/
│   ├── esp32-s/
│   └── esp8266/
├── scripts/
│   └── idf-env.sh             # aktywacja ESP-IDF (EIM)
├── esp.code-workspace         # workspace Cursor/VS Code
├── .gitignore
└── README.md
```

## ESP-IDF (SDK)

SDK instalujesz **poza repozytorium** — domyślnie przez **EIM** w `~/esp/`:

```bash
# Jednorazowa instalacja (jeśli brak):
eim install -p ~/esp -t esp32,esp32s2,esp32s3 -i v5.4.1 -n true --version-name v5.4.1

# Aktywacja środowiska w każdej nowej sesji terminala:
source /home/karas/Projects/esp/scripts/idf-env.sh

# Lub jednorazowe polecenie w kontekście IDF:
eim run idf.py --version v5.4.1
```

## Budowanie przykładu (blink)

```bash
source scripts/idf-env.sh
cd C/esp32-wroom/blink
idf.py set-target esp32
idf.py build flash monitor
```

ESP32-S (np. S3):

```bash
cd C/esp32-s/blink
idf.py set-target esp32s3
idf.py build flash monitor
```

## ESP8266

**ESP-IDF nie obsługuje ESP8266.** Projekty C dla ESP8266 wymagają innego toolchainu (Arduino, RTOS SDK). W tym repo używaj folderu `Micropython/esp8266/` lub dodaj projekt w `C/esp8266/` z własnym build systemem.

## MicroPython

- Firmware: [micropython.org/download](https://micropython.org/download/ESP32_GENERIC/) — nie commituj `.bin` firmware.
- Wgrywanie: **mpremote**, **Thonny**, `esptool.py`.
- Projekty: `Micropython/<płytka>/<nazwa>/main.py`.

## Dodawanie projektu

| Język        | Lokalizacja                              | Przykład                          |
|--------------|------------------------------------------|-----------------------------------|
| ESP-IDF (C)  | `C/<płytka>/<nazwa>/`                    | `C/esp32-wroom/sensor/`           |
| MicroPython  | `Micropython/<płytka>/<nazwa>/`          | `Micropython/esp8266/relay/`      |

Wspólny kod → odpowiedni folder `common/`.

## GitHub

https://github.com/KarasiOoo/esp
