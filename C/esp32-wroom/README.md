# ESP32-WROOM (target: `esp32`)

Moduły z układem **ESP32** (np. ESP32-WROOM-32).

## Nowy projekt ESP-IDF

```bash
source /home/karas/Projects/esp/scripts/idf-env.sh
cd /home/karas/Projects/esp/C/esp32-wroom
cp -r blink my_project
cd my_project
idf.py set-target esp32
idf.py build
```

Domyślny GPIO LED w `blink`: GPIO2 (wiele płytek devkit).
