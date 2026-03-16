#!/bin/bash
carpeta_origen="/home/ubuntu/bootcamp_drill"
destino="respaldos/respaldo.log"
echo "Iniciando guardado de respaldo del $(date)" >> "DESTINO"
echo "=======================================================" >> "$destino"
if [ ! -d "$carpeta_origen" ]; then
    echo "Error: la ruta '$carpeta_origen' no existe o no es un directorio"
fi
echo "Respaldo de $carpeta_origen" >> "$destino"
echo "=======================================================" >> "$destino"
find "$carpeta_origen" -maxdepth 1 -type f -exec sh -c '
    echo "-----------------------" >> "$2"
    echo "Archivo $1" >> "$2"
    echo "-----------------------" >> "$2"
    cat "$1" >> "$2"
    echo -e "\n" >> "$2"
' sh {} "$destino" \;

echo "Listo el contenido se ha consultado en $destino"
