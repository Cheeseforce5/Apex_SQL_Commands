-- Is a name prefix free? Lists every object (table, package, index, ...) whose name starts with the prefix.
-- Read only. Run in SQL Workshop > SQL Commands.
-- Replace MYAPP with the prefix. The backslash makes the underscore literal (otherwise _ matches any character).
-- No rows: the prefix is free to use in this schema.
select object_type, object_name, status
  from user_objects
 where object_name like 'MYAPP\_%' escape '\'
 order by object_type, object_name;
