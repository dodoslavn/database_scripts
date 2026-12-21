#!/bin/bash

NAME=$1
if  [ "$NAME" = "" ]
	then
	echo no db name as paramter
	exit 1
	fi
echo Creating database and account with name: $NAME
echo Enter new account password:
read PASSW

mysql -e "
CREATE DATABASE IF NOT EXISTS $NAME ;
CREATE USER IF NOT EXISTS $NAME@localhost IDENTIFIED BY '$PASSW' ;
GRANT ALL PRIVILEGES ON $NAME.* TO $NAME@localhost ;
FLUSH PRIVILEGES; "


if [ "$NAME" == "phpmyadmin" ]
	then
	mysql -e "
	ALTER USER $NAME@localhost IDENTIFIED BY '$PASSW';
	GRANT ALL PRIVILEGES ON *.* TO $NAME@localhost;
	FLUSH PRIVILEGES; "
	fi
