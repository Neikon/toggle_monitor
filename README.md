Toggle monitor HDMI (KDE)
=========================

Script: `toggle-monitor.sh`

Qué hace
--------
- Alterna el estado del monitor HDMI secundario (`HDMI-A-2` por defecto).
- Si está encendido, lo apaga (`kscreen-doctor output.HDMI-A-2.disable`).
- Si está apagado, lo enciende y fija el modo indicado (`output.HDMI-A-2.mode.<MODE_ID>`, por defecto `MODE_ID=1`, que en tu salida es 1080p60).
- Requiere `kscreen-doctor` (viene con Plasma) y `jq` para leer el JSON de salidas.

Uso
---
```bash
# Alternar usando valores por defecto
./toggle-monitor.sh

# Elegir otra salida
./toggle-monitor.sh HDMI-A-2

# Elegir otro modo (por id)
MODE_ID=2 ./toggle-monitor.sh
```

Crear atajo de teclado en KDE
-----------------------------
1. Preferencias del sistema → Accesos rápidos → Accesos rápidos personalizados.
2. “Editar” → “Nuevo” → “Acceso rápido global” → “Comando/URL”.
3. Pestaña “Acceso rápido”: asigna la combinación (ej. `Meta`+`F12`).
4. Pestaña “Acción”: en “Comando/URL” escribe `/var/home/neikon/.local/bin/toggle-monitor.sh`.
5. Aplica. Con esa tecla alternarás el monitor HDMI.

Nota: el script ya es ejecutable (`chmod +x toggle-monitor.sh`). Si usas otro nombre/ruta, ajusta en el paso 4.
