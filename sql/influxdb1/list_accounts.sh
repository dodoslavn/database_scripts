#!/bin/bash
# If authentication is on, export INFLUX_USERNAME and INFLUX_PASSWORD of an admin
# InfluxDB does not limit hosts per account

influx -execute "SHOW USERS"
