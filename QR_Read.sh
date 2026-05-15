#!/bin/bash

IMG="/tmp/qr_capture.png"

if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
    grim -g "$(slurp)" "$IMG"
else
    scrot -s "$IMG"
fi

CONTENIDO=$(zbarimg --quiet --raw "$IMG" 2>/dev/null)

if [ -z "$CONTENIDO" ]; then
    echo "No se ha detectado ningún código QR."
    rm -f "$IMG"
    exit 1
fi

echo "Contenido del QR:"
echo "$CONTENIDO"

if command -v wl-copy >/dev/null 2>&1; then
    echo -n "$CONTENIDO" | wl-copy
    echo "Contenido copiado al portapapeles."
elif command -v xclip >/dev/null 2>&1; then
    echo -n "$CONTENIDO" | xclip -selection clipboard
    echo "Contenido copiado al portapapeles."
else
    echo "No se encontró ningún programa para copiar al portapapeles."
fi

rm -f "$IMG"