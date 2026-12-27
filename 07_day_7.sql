-- Run below table script to create icc_world_cup table:

create table icc_world_cup
(
Team_1 Varchar(20),
Team_2 Varchar(20),
Winner Varchar(20)
);
INSERT INTO icc_world_cup values('India','SL','India');
INSERT INTO icc_world_cup values('SL','Aus','Aus');
INSERT INTO icc_world_cup values('SA','Eng','Eng');
INSERT INTO icc_world_cup values('Eng','NZ','NZ');
INSERT INTO icc_world_cup values('Aus','India','India');

-- 1- write a query to produce below output from icc_world_cup table.
-- team_name, no_of_matches_played , no_of_wins , no_of_losses

SELECT * FROM icc_world_cup;

WITH all_teams AS
	(SELECT Team_1 AS team_name, CASE WHEN Team_1 = Winner THEN 1 ELSE 0 END AS win_flag FROM icc_world_cup
	UNION ALL
	SELECT Team_2 AS team_name, CASE WHEN Team_2 = Winner THEN 1 ELSE 0 END AS win_flag FROM icc_world_cup)
SELECT team_name, COUNT(1) AS no_of_matches_played, SUM(win_flag) AS no_of_wins, COUNT(1) - SUM(win_flag) AS no_of_losses
FROM all_teams
GROUP BY team_name;
