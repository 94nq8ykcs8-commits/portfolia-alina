-- Analytical SQL Queries for FIDE Chess Database

-- Query 1: Full match details with player names, dates, tournament, ELO changes, and results
SELECT 
    p1.name AS white_player, 
    p2.name AS black_player, 
    Game.game_date, 
    Game.tournament_name, 
    Play.elo_change_white, 
    Play.elo_change_black, 
    Game.result 
FROM Play 
JOIN Players p1 ON Play.white_player_id = p1.players_id 
JOIN Players p2 ON Play.black_player_id = p2.players_id 
JOIN Game ON Play.game_id = Game.game_id;

-- Query 2: All distinct opponents of Magnus Carlsen
SELECT DISTINCT Players.name AS opponent_name 
FROM Players 
WHERE Players.players_id IN (
    SELECT Play.black_player_id 
    FROM Play 
    JOIN Players p ON Play.white_player_id = p.players_id 
    WHERE p.name = 'Magnus Carlsen' 
    UNION 
    SELECT Play.white_player_id 
    FROM Play 
    JOIN Players p ON Play.black_player_id = p.players_id 
    WHERE p.name = 'Magnus Carlsen'
);

-- Query 3: Total number of games played per player (ranked descending)
SELECT 
    Players.name, 
    COUNT(*) AS total_games 
FROM Players 
JOIN Play ON Players.players_id = Play.white_player_id 
          OR Players.players_id = Play.black_player_id 
GROUP BY Players.players_id, Players.name 
ORDER BY total_games DESC;
