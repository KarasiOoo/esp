# ESP32-S (target: `esp32s2` / `esp32s3`)

Układy **ESP32-S2**, **ESP32-S3** itd. Szablon `blink` domyślnie ustawiony na **esp32s3**.

## Nowy projekt

```bash
source /home/karas/Projects/esp/scripts/idf-env.sh
cd /home/karas/Projects/esp/C/esp32-s
cp -r blink my_project
cd my_project
idf.py set-target esp32s3   # lub esp32s2
idf.py build
```

Dostosuj `BLINK_GPIO` w `main/blink.c` do swojej płytki (S3 DevKit: często GPIO48).
