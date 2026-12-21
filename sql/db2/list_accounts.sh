#!/bin/bash
# Run as the instance owner, for example db2inst1
# Db2 does not limit hosts per account

NAME=$1
if  [ "$NAME" = "" ]
	then
	echo usage: $0 database_name
	exit 1
	fi

db2 connect to $NAME &&
db2 "SELECT grantee AS account, connectauth, dbadmauth
     FROM syscat.dbauth
     WHERE granteetype = 'U'
     ORDER BY grantee"
db2 connect reset
