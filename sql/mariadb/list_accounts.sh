#!/bin/bash

mysql -e "
SELECT User AS account, Host AS connects_from
FROM mysql.user
ORDER BY User, Host; "
