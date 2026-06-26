#!/usr/bin/env bash
# Aktywacja ESP-IDF (EIM lub instalacja w ~/esp/v5.4.1/esp-idf).
# Użycie: source /home/karas/Projects/esp/scripts/idf-env.sh

IDF_VERSION="${IDF_VERSION:-v5.4.1}"
export IDF_PYTHON_CHECK_CONSTRAINTS="${IDF_PYTHON_CHECK_CONSTRAINTS:-0}"

_idf_export=""

# 1) Standardowa ścieżka EIM
for _candidate in \
  "${HOME}/esp/${IDF_VERSION}/esp-idf/export.sh" \
  "${HOME}/esp/esp-idf/export.sh"; do
  if [[ -f "$_candidate" ]]; then
    _idf_export="$_candidate"
    break
  fi
done

# 2) EIM registry (jeśli skonfigurowany)
if [[ -z "$_idf_export" && -f "${HOME}/.espressif/tools/eim_idf.json" ]]; then
  _idf_path="$(python3 - <<'PY' 2>/dev/null
import json, os
p = os.path.expanduser("~/.espressif/tools/eim_idf.json")
try:
    d = json.load(open(p))
    selected = d.get("idfSelectedId")
    for entry in d.get("idfInstalled", []):
        if selected and entry.get("id") != selected:
            continue
        path = entry.get("path") or entry.get("idfPath")
        if path and os.path.isfile(os.path.join(path, "export.sh")):
            print(path)
            break
except Exception:
    pass
PY
)"
  if [[ -n "${_idf_path:-}" ]]; then
    _idf_export="${_idf_path}/export.sh"
  fi
fi

if [[ -z "$_idf_export" || ! -f "$_idf_export" ]]; then
  echo "ESP-IDF not found. Expected: ~/esp/${IDF_VERSION}/esp-idf/export.sh" >&2
  echo "Install: eim install -p ~/esp -t esp32,esp32s2,esp32s3 -i ${IDF_VERSION} -n true --version-name ${IDF_VERSION}" >&2
  return 1 2>/dev/null || exit 1
fi

# shellcheck source=/dev/null
source "$_idf_export"
echo "ESP-IDF: ${_idf_export%/export.sh}"
