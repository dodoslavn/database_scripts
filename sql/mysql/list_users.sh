#!/bin/bash

mysql -e "
SELECT User AS user, Host AS connects_from
FROM mysql.user
ORDER BY User, Host; "
