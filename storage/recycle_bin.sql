-- Dropped tables still waiting in the recycle bin. They keep counting against the storage quota.
-- Read only. Run in SQL Workshop > SQL Commands.
select count(*)                         as dropped_objects,
       round(sum(space) * 8 / 1024, 1)  as approx_mb
  from user_recyclebin;
