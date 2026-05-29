select * from ipl_ball;
select * from ipl_matches;

--Getting top 10 aggressive batters
select batsman, sum(batsman_runs) as total_runs, count(*) as balls_faced,
(sum(batsman_runs) * 100.0 / count(*)) as strike_rate
from ipl_ball
where extras_type != 'wides'
group by batsman
having count(*) >= 500
order by strike_rate desc
limit 10;

--Getting top 10 anchor batters
select batsman, sum(batsman_runs) as total_runs, sum(is_wicket) as total_dismissals,
(sum(batsman_runs) * 1.0 / sum(is_wicket)) as average
from ipl_ball
group by batsman
having sum(is_wicket) > 2 and sum(is_wicket) > 0 and count(*) >= 750
order by average desc
limit 10;

--Getting top 10 hard-hitters
select batsman, sum(batsman_runs) as total_runs,
sum(case when batsman_runs in (4,6) then batsman_runs else 0 end) as boundary_runs,
(sum(case when batsman_runs in (4,6) then batsman_runs else 0 end) * 100.0 / sum(batsman_runs)) as boundary_percentage
from ipl_ball
group by batsman
having sum(batsman_runs) > 0 and count(*) >= 750
order by boundary_percentage desc
limit 10;