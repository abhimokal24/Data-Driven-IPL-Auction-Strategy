/* Final Assessment */

--Q.1
select count(distinct city) as city_count from ipl_matches;

--Q.2
create table deliveries_v02 as
select *,
case when total_runs >= 4 then 'boundary'
	 when total_runs = 0 then 'dot'
	 else 'other'
	end as ball_result
from ipl_ball;

--Q.3
select
count(case when ball_result = 'boundary' then 1 end) as total_boundary,
count(case when ball_result = 'dot' then 1 end) as total_dots
from deliveries_v02;

--Q.4
select batting_team as team,
count(case when ball_result = 'boundary' then 1 end) as boundaries_scored
from deliveries_v02
group by batting_team
order by boundaries_scored desc;

--Q.5
select bowling_team as team,
count(case when ball_result = 'dot' then 1 end) as dots_bowled
from deliveries_v02
group by bowling_team
order by dots_bowled desc;

--Q.6
select dismissal_kind, count(dismissal_kind) as total_dismissals
from deliveries_v02
where dismissal_kind != 'NA'
group by dismissal_kind;

--Q.7
select bowler, sum(extra_runs) as extras
from ipl_ball
group by bowler
order by extras desc
limit 5;

--Q.8
create table deliveries_v03 as
select d.*, i.venue, i.match_date
from deliveries_v02 as d
left join (select id, venue, date as match_date from ipl_matches) as i
on d.id = i.id;

select * from deliveries_v03;

--Q.9
select venue, sum(total_runs) as runs_scored
from deliveries_v03
group by venue
order by runs_scored desc;

--Q.10

select extract(year from match_date) as year,
sum(total_runs) as runs_scored
from deliveries_v03
where venue = 'Eden Gardens'
group by extract(year from match_date)
order by runs_scored desc;