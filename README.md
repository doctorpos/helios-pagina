# Helios

Página del proyecto Helios, el centro de operaciones de seguridad asistido por IA local del Equipo Helios
(Hack Infra Futuro 2026, UDD).

https://doctorpos.github.io/helios-pagina/

Es un solo `index.html` sin compilación. GitHub Pages lo publica desde `main`.

## Cambiar el video

`herramientas/video.sh` recibe la ruta del video y, si se quiere, el segundo que queda de portada (3 por omisión).
Deja `media/helios.mp4` y `media/portada.jpg`; después se hace commit y push de `media/`. Necesita `ffmpeg`.
