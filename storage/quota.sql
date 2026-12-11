-- Storage quota: how much of the schema allowance is used.
-- Read only. Run in SQL Workshop > SQL Commands.
-- quota_mb is empty (or -1) when the schema has no limit on that tablespace.
select tablespace_name,
       round(bytes / 1048576, 1)     as used_mb,
       round(max_bytes / 1048576, 1) as quota_mb
  from user_ts_quotas;
