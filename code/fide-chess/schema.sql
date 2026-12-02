-- FIDE Chess Rating & Tournament Database Schema
-- Project: International Chess Tournament Modeling (FIDE Rating System)

DROP TABLE IF EXISTS Play;
DROP TABLE IF EXISTS Game;
DROP TABLE IF EXISTS Tournament;
DROP TABLE IF EXISTS Players;
DROP TABLE IF EXISTS FIDE;

CREATE TABLE FIDE (
    FIDE_country VARCHAR(3) PRIMARY KEY
);

CREATE TABLE Players (
    players_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(3),
    ELO INTEGER
);

CREATE TABLE Tournament (
    tournament_name VARCHAR(100) PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE,
    FIDE_country VARCHAR(3) REFERENCES FIDE(FIDE_country)
);

CREATE TABLE Game (
    game_id INTEGER PRIMARY KEY,
    tournament_name VARCHAR(100) REFERENCES Tournament(tournament_name),
    game_date DATE NOT NULL,
    result VARCHAR(10) NOT NULL
);

CREATE TABLE Play (
    game_id INTEGER REFERENCES Game(game_id),
    white_player_id INTEGER REFERENCES Players(players_id),
    black_player_id INTEGER REFERENCES Players(players_id),
    elo_change_white INTEGER DEFAULT 0,
    elo_change_black INTEGER DEFAULT 0,
    PRIMARY KEY (game_id, white_player_id, black_player_id)
);
