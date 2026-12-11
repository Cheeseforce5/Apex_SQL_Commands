# APEX SQL Commands

Commands for Oracle APEX that keep coming up. They work on any app's schema; replace the placeholders noted in each file.

**This repository is public.** Keep it generic: no server addresses, workspace or schema names, table names of our
apps, or data.

Each file starts by saying whether it is **read only** or **changes data**.

## How to run them

- Paste into **SQL Workshop > SQL Commands** and click Run. **SQL Commands runs one statement at a time:** paste one
  command, Run, then the next. (A `begin ... end;` block counts as one statement.)
- A `:name` anywhere in the text, even inside quotes, makes SQL Commands ask for a bind variable. In a string, build
  it with `chr(58)` instead, for example `'G65' || chr(58) || 'Doors'`.
- To give storage back, use `truncate table x` instead of `delete from x`: a delete keeps the space with the table.

## Storage

| File | What it does | |
|---|---|---|
| [storage/quota.sql](storage/quota.sql) | How much of the storage allowance is used (shows unlimited when there is no limit) | read only |
| [storage/space_by_table.sql](storage/space_by_table.sql) | Space used per table, biggest first | read only |
| [storage/recycle_bin.sql](storage/recycle_bin.sql) | Space held by dropped tables | read only |
| [storage/purge_recycle_bin.sql](storage/purge_recycle_bin.sql) | Empties the recycle bin | **changes data** |

`ORA-01536: space quota exceeded` means the allowance is full: run `quota.sql` and `space_by_table.sql`, free
space (truncate what is no longer needed, purge the recycle bin), then rerun the step that failed.

## Objects

| File | What it does | |
|---|---|---|
| [objects/prefix_check.sql](objects/prefix_check.sql) | Is a name prefix free in this schema? | read only |
