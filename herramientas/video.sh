#!/usr/bin/env bash
# Deja el video listo para la página: H.264 con inicio rápido en media/helios.mp4 y la portada sacada del mismo video.
# Uso: herramientas/video.sh VIDEO [SEGUNDO_DE_LA_PORTADA]
set -euo pipefail
entrada=$(realpath "${1:?falta la ruta del video}"); t=${2:-3}
cd "$(dirname "$0")/.."
ffmpeg -y -loglevel error -i "$entrada" -vf "scale='min(1920,iw)':-2" -c:v libx264 -preset slow -crf 23 \
  -maxrate 6M -bufsize 12M -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart media/helios.mp4
ffmpeg -y -loglevel error -ss "$t" -i media/helios.mp4 -frames:v 1 -q:v 3 media/portada.jpg
tam=$(stat -c %s media/helios.mp4)
# GitHub rechaza archivos de más de 100 MB.
[ "$tam" -lt 95000000 ] || { echo "media/helios.mp4 pesa $((tam / 1000000)) MB: sube -crf y repite" >&2; exit 1; }
echo "media/helios.mp4 $((tam / 1000000)) MB, portada en el segundo $t"
