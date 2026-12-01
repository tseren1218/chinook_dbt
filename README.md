# chinook_dbt

A dbt project built on the [Chinook](https://github.com/lerocha/chinook-database) sample database, using a medallion architecture. The same code runs on **SQL Server, PostgreSQL, Oracle and MySQL**.

```
source (raw Chinook) ──> bronze ──> silver ──> gold
```

| Layer  | Materialization | Purpose |
|--------|-----------------|---------|
| bronze | view  | 1:1 with the source tables. Column names standardized to snake_case. |
| silver | table | Cleaned and enriched entities (track + album + artist + genre, customer + support rep, ...). |
| gold   | table | Star schema (`gold_dim_*`, `gold_fct_sales`) and business aggregates (`gold_sales_by_*`, `gold_employee_performance`). |

## Setup

`profiles.yml` is not part of this repo. Create a profile named **`chinook`**, ideally with one target per engine:

```bash
dbt build --target sqlserver
dbt build --target postgres
dbt build --target oracle
dbt build --target mysql
```

Run one layer at a time with `dbt build --select tag:bronze` (or `tag:silver`, `tag:gold`).

## Cross-database rules

All models are written in plain ANSI SQL that all four engines accept:

- No `AS` on table aliases (Oracle rejects it). `AS` is used on column aliases only.
- String concatenation uses nested two-argument `concat()`. `||` and `+` aren't portable.
- `cast()` only to `decimal(p, s)` or `date`. MySQL can't cast to `varchar` or `integer`.
- `group by` lists full column expressions: no positional `group by 1`, no grouping by alias.
- No `order by` in models, no `limit`/`top`, no boolean literals, no CTEs.
- The only engine-specific SQL is the year extraction, in `macros/year_of.sql` (SQL Server uses `year()`, the other engines use `extract()`).

## Source configuration (`dbt_project.yml` vars)

Each engine stores Chinook in a different schema and with different naming conventions, so both are set per adapter (`target.type`):

```yaml
vars:
  chinook_source_schema:   # where the raw tables live
    sqlserver: Chinook
    postgres: chinook
    oracle: Chinook
    mysql: Chinook
  chinook_naming:          # pascal = Album.AlbumId, snake = album.album_id
    sqlserver: pascal
    postgres: snake
    oracle: pascal
    mysql: pascal
```

Source identifiers are unquoted, so each engine applies its own case folding. The `chinook_col()` macro renders raw column names in the right convention for each engine, so the bronze models are the only place that knows about raw naming.

**Before your first run, check these values against your databases.** The defaults assume the official lerocha scripts. The PostgreSQL script switched to snake_case in v1.4.5, so an older PostgreSQL load needs a different setting.

## Notes

- All layers build into the target schema and are told apart by model prefix (`bronze_`, `silver_`, `gold_`). This avoids creating extra schemas, which on Oracle means creating extra users. To split the layers into separate schemas, add `+schema: bronze` (and so on) under `models:` in `dbt_project.yml`.
- On MySQL the schema is the database. Point the target at a separate database from the raw `Chinook` one if you don't want models written next to the source tables.
- Tests use the `tests:` key and only built-in generic tests, with no packages, so the project still works with adapters that lag behind on dbt-core versions (e.g. dbt-mysql).
