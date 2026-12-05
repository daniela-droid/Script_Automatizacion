#! /bin/bash

#verificamos permisos de superusuario
if [[ $EUID -ne 0 ]]; then
	echo "Este script debe ejecutarse como root."
	exit 1
fi

while true; do
	echo "======================================================="
	read -p "Ingresa el nombre del nuevo usuario (o escribe salir): " usuario

	#condicion de salida
	if [[ "$usuario" == "salir" ]];then
	echo "Proceso terminado."
	break
	fi
	#validar que no este vacio
	if [[ -z "$usuario"  ]]; then
	echo "Error: el nombre no puede estar vacio"
	continue
	fi
	#validar si ya existe el usuario
	if id "$usuario" &>/dev/null; then
	echo "Avisa: El "$usuario" ya existe"
	continue
	fi

	read -p "Ingresa el nombre del grupo para "$usuario" " grupo
	#validar si el grupo ya existe
	if getent group "$grupo" &>/dev/null; then
	echo "El grupo '$grupo' ya existe"
	else
		groupadd "$grupo"
		echo "grupo '$grupo' creado."
	fi

	#crear usuario, asignar grupo y crear directorio personal
	useradd -m -g "$grupo" -s /bin/bash "$usuario"

	#asignar contrasenia de forma interactiva y segura
	echo "Asignar una contrasenia para $usuario"
	passwd "$usuario"


	read -p  "Desea crear un directorio de trabajo especifico: " dir

	if [[ -n "$dir" ]]; then
	mkdir -p "$dir"
	chown  "$usuario":"$grupo" "$dir"
	chmod 750 "$dir"
	echo "Directorio '$dir' creado y asignado correctamente"
	fi
	echo "Usuario '$usuario' configurado con exito!"
done	
