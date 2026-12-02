# FIDE Chess Rating & Tournament Database Project

A relational database project modeling the **FIDE rating system** for international chess tournaments, tracking players, federations, tournament schedules, match results, and zero-sum ELO rating changes.

## Project Structure

- `schema.sql` — DDL statements (`CREATE TABLE`) defining the relational schema (`FIDE`, `Players`, `Tournament`, `Game`, `Play`).
- `seed_data.sql` — DML statements (`INSERT INTO`) populating the database with 15 grandmasters, 4 international tournaments (including *Almaty Open 2026*), and 25 match records.
- `queries.sql` — Analytical SQL queries for match histories, head-to-head opponent lookups, and player game-count aggregations.
- `database_project_report.pdf` — Full project documentation including the ER diagram, schema design, dataset description, and query execution outputs.

## Entity-Relationship Overview

- **FIDE** (`FIDE_country` PK): Chess federations organizing tournaments and affiliating players.
- **Players** (`players_id` PK, `name`, `country`, `ELO`): Individual chess players and their FIDE ELO ratings.
- **Tournament** (`tournament_name` PK, `start_date`, `end_date`, `FIDE_country` FK): International chess competitions.
- **Game** (`game_id` PK, `tournament_name` FK, `game_date`, `result`): Individual games played within tournaments (`1-0`, `0-1`, `1/2-1/2`).
- **Play** (`game_id` FK, `white_player_id` FK, `black_player_id` FK, `elo_change_white`, `elo_change_black`): Associative table linking white and black players to each game along with ELO rating adjustments.

## How to Run

Using SQLite:
```bash
sqlite3 fide_chess.db < schema.sql
sqlite3 fide_chess.db < seed_data.sql
sqlite3 fide_chess.db < queries.sql
```
