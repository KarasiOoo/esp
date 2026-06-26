#!/usr/bin/env bash
# Aktywacja ESP-IDF zainstalowanego przez EIM (Espressif Installation Manager).
# Użycie: source /home/karas/Projects/esp/scripts/idf-env.sh

EIM="${EIM:-/home/karas/Pobrane/eim-gui-linux-x64/eim}"
IDF_VERSION="${IDF_VERSION:-v5.4.1}"
EIM_JSON="${HOME}/.espressif/tools/eim_idf.json"

if [[ ! -x "$EIM" ]]; then
  echo "EIM not found: $EIM" >&2
  return 1 2>/dev/null || exit 1
fi

# Preferuj skrypt aktywacji wygenerowany przez EIM
if [[ -f "$EIM_JSON" ]]; then
  _idf_path="$(python3 - <<'PY' 2>/dev/null
import json, os
p = os.path.expanduser("~/.espressif/tools/eim_idf.json")
try:
    d = json.load(open(p))
    for entry in d.get("idfInstalled", []):
        if entry.get("isActive") or not d.get("idfSelectedId"):
            path = entry.get("path") or entry.get("idfPath")
            if path:
                print(path)
                break
    else:
        for entry in d.get("idfInstalled", []):
            path = entry.get("path") or entry.get("idfPath")
            if path:
                print(path)
                break
except Exception:
    pass
PY
)"
  if [[ -n "${_idf_path:-}" && -f "${_idf_path}/export.sh" ]]; then
    # shellcheck source=/dev/null
    source "${_idf_path}/export.sh"
    echo "ESP-IDF: ${_idf_path}"
    return 0 2>/dev/null || exit 0
  fi
fi

# Fallback: standardowa ścieżka EIM
for _candidate in \
  "${HOME}/esp/${IDF_VERSION}/esp-idf/export.sh" \
  "${HOME}/esp/esp-idf/${IDF_VERSION}/export.sh" \
  "${HOME}/esp/esp-idf/export.sh" \
  "${HOME}/esp/${IDF_VERSION}/export.sh"; do
  if [[ -f "$_candidate" ]]; then
    # shellcheck source=/dev/null
    source "$_candidate"
    echo "ESP-IDF: ${_candidate%/export.sh}"
    return 0 2>/dev/null || exit 0
  fi
done

echo "ESP-IDF not found. Install with:" >&2
echo "  $EIM install -p ~/esp -t esp32,esp32s2,esp32s3 -i ${IDF_VERSION} -n true --version-name ${IDF_VERSION}" >&2
return 1 2>/dev/null || exit 1
