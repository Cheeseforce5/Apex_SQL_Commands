-- Space used per table, biggest first. Large text and file columns (LOBs) are counted with their table.
-- Read only. Run in SQL Workshop > SQL Commands.
-- Space stays with a table after DELETE; only TRUNCATE (or DROP) gives it back to the quota.
select nvl(l.table_name, s.segment_name)  as tbl,
       round(sum(s.bytes) / 1048576, 1)    as mb
  from user_segments s
  left join user_lobs l on l.segment_name = s.segment_name
 group by nvl(l.table_name, s.segment_name)
 order by 2 desc;
