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

