#!/bin/bash
# Run as the oracle system user
# In Oracle an account is also its own schema, so there is no database to create

NAME=$1
PDB=$2
if  [ "$NAME" = "" ] || [ "$PDB" = "" ]
	then
	echo usage: $0 account_name pluggable_database
	exit 1
	fi
echo Creating account with name: $NAME
echo Enter new account password:
read PASSW

sqlplus -s / as sysdba <<SQL
WHENEVER SQLERROR EXIT FAILURE
SET DEFINE OFF
ALTER SESSION SET CONTAINER = $PDB;
CREATE USER $NAME IDENTIFIED BY "$PASSW" DEFAULT TABLESPACE users QUOTA UNLIMITED ON users;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE, CREATE PROCEDURE, CREATE TRIGGER TO $NAME;
SQL
