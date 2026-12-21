#!/bin/bash
# Run as the postgres system user
# Allowed hosts come from pg_hba.conf, the first matching rule wins

psql -c "
SELECT a.rolname AS account,
       COALESCE(h.address || COALESCE(' ' || h.netmask, ''), 'local socket') AS connects_from,
       array_to_string(h.database, ',') AS database,
       h.auth_method AS method
FROM pg_roles a
LEFT JOIN pg_hba_file_rules h
       ON 'all' = ANY (h.user_name)
       OR a.rolname = ANY (h.user_name)
       OR EXISTS (SELECT FROM pg_roles g
                  WHERE '+' || g.rolname = ANY (h.user_name)
                  AND pg_has_role(a.oid, g.oid, 'member'))
WHERE a.rolcanlogin
ORDER BY a.rolname, h.line_number; "
