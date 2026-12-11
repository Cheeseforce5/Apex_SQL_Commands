-- Storage quota: how much of the schema allowance is used.
-- Read only. Run in SQL Workshop > SQL Commands.
-- quota_mb says unlimited when the schema has no limit on that tablespace (Oracle stores that as -1).
-- A real quota of 0 means existing tables stay but cannot grow.
select tablespace_name,
       round(bytes / 1048576, 1) as used_mb,
       case when max_bytes = -1 then 'unlimited'
            else to_char(round(max_bytes / 1048576, 1)) end as quota_mb
  from user_ts_quotas;
