#!/bin/bash
# Run as root
# Db2 has no own accounts, it uses system accounts

NAME=$1
INSTANCE=${2:-db2inst1}
if  [ "$NAME" = "" ] || [ ${#NAME} -gt 8 ]
	then
	echo usage: $0 name_up_to_8_characters [instance]
	exit 1
	fi
echo Creating database and account with name: $NAME
echo Enter new account password:
read PASSW

if ! id $NAME > /dev/null 2>&1
	then
	useradd -m $NAME
	echo "$NAME:$PASSW" | chpasswd
	fi

# creating a database takes several minutes
su - $INSTANCE -c "db2 create database $NAME"
su - $INSTANCE -c "db2 connect to $NAME && db2 grant dbadm on database to user $NAME"
