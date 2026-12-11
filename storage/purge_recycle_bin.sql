-- CHANGES DATA, CANNOT BE UNDONE: permanently removes the tables that were already dropped (the recycle bin),
-- so they can no longer be restored with FLASHBACK TABLE ... TO BEFORE DROP. Tables in use are not touched.
-- Check first with recycle_bin.sql. Run in SQL Workshop > SQL Commands.
purge recyclebin;
