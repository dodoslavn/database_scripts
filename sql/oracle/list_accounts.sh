#!/bin/bash
# Run as the oracle system user
# Oracle does not limit hosts per account, see sqlnet.ora for host restrictions

PDB=$1
if  [ "$PDB" = "" ]
	then
	echo usage: $0 pluggable_database
	exit 1
	fi

sqlplus -s / as sysdba <<SQL
WHENEVER SQLERROR EXIT FAILURE
SET LINESIZE 200 PAGESIZE 1000
COLUMN account FORMAT A40
ALTER SESSION SET CONTAINER = $PDB;
SELECT username AS account, account_status
FROM dba_users
ORDER BY username;
SQL
