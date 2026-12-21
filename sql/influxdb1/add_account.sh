#!/bin/bash
# If authentication is on, export INFLUX_USERNAME and INFLUX_PASSWORD of an admin

NAME=$1
if  [ "$NAME" = "" ]
	then
	echo no db name as paramter
	exit 1
	fi
echo Creating database and account with name: $NAME
echo Enter new account password:
read PASSW

set -e
influx -execute "CREATE DATABASE \"$NAME\""
influx -execute "CREATE USER \"$NAME\" WITH PASSWORD '$PASSW'"
influx -execute "GRANT ALL ON \"$NAME\" TO \"$NAME\""
