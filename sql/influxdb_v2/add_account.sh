#!/bin/bash
# Needs the influx CLI configured with an operator token
# In InfluxDB 2 a database is called a bucket

NAME=$1
ORG=$2
if  [ "$NAME" = "" ] || [ "$ORG" = "" ]
	then
	echo usage: $0 account_name organization
	exit 1
	fi
echo Creating bucket and account with name: $NAME
echo Enter new account password, at least 8 characters:
read PASSW

set -e
influx bucket create --name "$NAME" --org "$ORG"
BUCKET_ID=$(influx bucket list --name "$NAME" --org "$ORG" --hide-headers | awk '{print $1}')
influx user create --name "$NAME" --password "$PASSW" --org "$ORG"
# prints the API token of the new account
influx auth create --user "$NAME" --org "$ORG" --read-bucket "$BUCKET_ID" --write-bucket "$BUCKET_ID"
