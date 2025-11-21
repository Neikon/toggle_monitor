#!/usr/bin/env bash
set -euo pipefail

OUTPUT="${1:-HDMI-A-2}"       # Salida HDMI a gestionar (por argumento)
MODE_ID="${MODE_ID:-1}"       # Id de modo preferido (por entorno, 1 = 1080p@60 en tu HDMI)

# Lee el estado actual ("enabled"/"disabled") desde JSON para evitar parsear texto
STATE=$(kscreen-doctor -j | jq -r --arg out "$OUTPUT" '
  .outputs[] | select(.name==$out) | (if .enabled then "enabled" else "disabled" end)
')

if [[ -z "$STATE" || "$STATE" == "null" ]]; then
  echo "No se encontró la salida $OUTPUT en kscreen-doctor" >&2
  exit 1
fi

if [[ "$STATE" == "enabled" ]]; then
  echo "→ Apagando $OUTPUT"
  kscreen-doctor "output.$OUTPUT.disable"
  exit 0
fi

echo "→ Encendiendo $OUTPUT en modo $MODE_ID"
kscreen-doctor \
  "output.$OUTPUT.enable" \
  "output.$OUTPUT.mode.$MODE_ID"
