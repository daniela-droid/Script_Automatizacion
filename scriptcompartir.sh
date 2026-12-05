#!/bin/bash

Directorio="/home/biayo/Documentos/LAB"
Destino="/home/biayo/backup_obsidian1.gz"

comprimir(){
tar -czf "$Destino" "$Directorio"

}


if [[ -d "$Directorio" ]]; then
	echo "El dictorio existe"
	sleep 1
	echo "Comprimiendo Archivo..."
	comprimir
else
	echo "Esta mal la ruta"

fi
