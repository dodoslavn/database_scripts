#!/bin/bash
# Run as the postgres system user

NAME=$1
if  [ "$NAME" = "" ]
	then
	echo no db name as paramter
	exit 1
	fi
echo Creating database and account with name: $NAME
echo Enter new account password:
read PASSW

# \gexec runs the selected command, only if it does not exist yet
psql -v ON_ERROR_STOP=1 -v name="$NAME" -v passw="$PASSW" <<'SQL'
SELECT format('CREATE ROLE %I LOGIN PASSWORD %L', :'name', :'passw')
WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'name') \gexec

SELECT format('CREATE DATABASE %I OWNER %I', :'name', :'name')
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = :'name') \gexec

GRANT ALL PRIVILEGES ON DATABASE :"name" TO :"name";
SQL
