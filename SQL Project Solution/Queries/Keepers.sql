WITH BattingStats AS (
    SELECT 
        batsman AS player,
        SUM(batsman_runs) AS total_runs,
        COUNT(*) AS balls_faced,
        SUM(CASE WHEN dismissal_kind IS NOT NULL THEN 1 ELSE 0 END) AS dismissals,
        (SUM(batsman_runs) * 1.0) / NULLIF(SUM(CASE WHEN dismissal_kind IS NOT NULL THEN 1 ELSE 0 END), 0) AS batting_average
    FROM 
        IPL_ball
    GROUP BY 
        batsman
),
KeepingStats AS (
    SELECT 
        fielder AS player,
        SUM(CASE WHEN dismissal_kind = 'stumped' THEN 1 ELSE 0 END) AS stumpings,
        SUM(CASE WHEN dismissal_kind = 'caught' THEN 1 ELSE 0 END) AS catches
    FROM 
        IPL_ball
    GROUP BY 
        fielder
)
SELECT 
    bs.player,
    bs.total_runs,
    bs.batting_average,
    ks.stumpings,
    ks.catches
FROM 
    BattingStats bs
JOIN 
    KeepingStats ks ON bs.player = ks.player
ORDER BY 
    (ks.stumpings + ks.catches) DESC
limit 2;
