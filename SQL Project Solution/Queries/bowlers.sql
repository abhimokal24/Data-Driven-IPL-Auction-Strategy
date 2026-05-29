select * from ipl_ball;
select * from ipl_matches;

--Getting top 10 economical bowlers
select bowler, sum(total_runs) as runs_conceded, count(*) as ball_bowled,
(sum(total_runs) * 6.0 / count(*)) as economy
from ipl_ball
group by bowler
having count(*) >= 500
order by economy asc
limit 10;

--Getting top 10 wicket-taking bowlers
select bowler, sum(is_wicket) as total_wickets, count(*) as balls_bowled,
(count(*) * 1.0 / sum(is_wicket)) as balling_sr
from ipl_ball
group by bowler
having count(*) >= 500
order by balling_sr asc
limit 10;