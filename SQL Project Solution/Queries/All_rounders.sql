select * from ipl_ball;
select * from ipl_matches;

--Getting top 10 all-rounders
select batsman as player, sum(batsman_runs) as total_runs, count(*) as balls_faced,
(sum(batsman_runs)*100.0 / count(*)) as batting_sr
from ipl_ball
group by batsman
having count(*) >= 500

select bowler as player, sum(is_wicket) as total_wickets, count(*) as balls_bowled,
(count(*) * 1.0 / sum(case when is_wicket = 1 then 1 else 0 end)) as bowling_sr
from ipl_ball
group by bowler
having count(*) >= 300

with batting as (
	select batsman as player, sum(batsman_runs) as total_runs, count(*) as balls_faced,
(sum(batsman_runs)*100.0 / count(*)) as batting_sr
from ipl_ball
group by batsman
having count(*) >= 500
),
bowling as (
	select bowler as player, sum(is_wicket) as total_wickets, count(*) as balls_bowled,
(count(*) * 1.0 / sum(case when is_wicket = 1 then 1 else 0 end)) as bowling_sr
from ipl_ball
group by bowler
having count(*) >= 300
)
select a.player, a.balls_faced, a.total_runs, a.batting_sr, b.balls_bowled, b.total_wickets, b.bowling_sr
from batting as a
inner join bowling as b
on a.player = b.player
limit 10;