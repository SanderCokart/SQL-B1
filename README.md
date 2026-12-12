# B1 — SQL coursework (Domein B Level 1/2)

Tiny MySQL exercise: a `songs` table (`ID`, `Artist`, `Title`) with three
seed rows, plus practice queries. No application code — the database is the
deliverable.

## What the assignment was

Introductory SQL coursework (the dump's database is `db_level2_opdr1`):
create a `songs` table, insert rows, then UPDATE/SELECT/DELETE
exercises — including selecting a random song and deleting by artist —
recorded in the original `SQL codes used.txt`. No application code;
the database itself is the deliverable.

## Stack after modernization

- MySQL 8.0 via `docker-compose.yml` (project `B1`, service `mysql`,
  `127.0.0.1:3306`, root/rootpassword, database `db_level2_opdr1`)
- `songs.sql` — schema + seed data, modernized to `utf8mb4` and plain
  `int` (no deprecated display widths); auto-imported on first start
- `queries.sql` — the practice UPDATE/SELECT/DELETE set as executable SQL

## Run

```powershell
docker compose up -d   # from this folder; wait until healthy
docker exec -i mysql mysql -uroot -prootpassword db_level2_opdr1 < .\queries.sql
```

## Verify

`SELECT * FROM songs;` returns the three seeded rows. A recorded run lives in
`b1-query-log.txt`.
