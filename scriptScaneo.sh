#! /bin/bash

#creamos nuestro dominio a escanear o bien la ip en este caso 
#usaremos la ip local para escanear nuestra maquina o servidor local
IP="127.0.0.1"

#creamos el arreglo de puertos
puertos=(21 22 8080 53 128 445 4000 50 32)

#creamos el for para recorrer el arreglo
for puertos in "${puertos[@]}"; do

#usamos la herramienta nativa de linux /dev/tcp para escanear
#usamos timeout para que si el puerto lanza drop no se detenga el escaneo
if timeout 1 bash -c "</dev/tcp/$IP/puertos" 2>/dev/null; then
	echo -e "\e[35m [+]puerto $puerto abierto...\e[0m"
else
	echo -e "\e[34m [-]puerto $puerto cerrado...\e[0m"
fi

done

echo -e "Se ha escaneado a ${#puertos[@]} puertos en total."
