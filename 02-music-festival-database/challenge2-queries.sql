#QUERY 1
drop view if exists query_01;
CREATE VIEW query_01 AS
SELECT ceil(count (*)/2.0) AS squirrels_needed
FROM festivalgoer fg
WHERE fg.owns_glass = 0;
select * from query_01;

-- Total rows: 175140


#QUERY 2
drop view if exists query_02;
create view query_02 as
select p.nationality, count(p.nationality) volume
from person p
join festivalgoer fg on p.id_person = fg.id_festivalgoer
group by p.nationality
order by p.nationality ASC;

#QUERY 3
drop view if exists query_03;
CREATE VIEW query_03 AS
SELECT per.*, fg.*
FROM person per
JOIN festivalgoer fg ON per.id_person = fg.id_festivalgoer
JOIN festivalgoer_consumes fc ON fc.id_festivalgoer = fg.id_festivalgoer
JOIN product prod ON prod.id_product = fc.id_product
JOIN food fo ON fo.id_food = prod.id_product
WHERE fg.is_spicy_tolerant = 0
 	AND fo.is_spicy = 1
 	AND fg.health_status = 'dizzy'
ORDER BY per.id_person ASC;

select * from query_03;

-- Total rows: 11785

#QUERY 4
drop view if exists query_04;
create view query_04 as
select p.*
from person p
join festivalgoer fg on p.id_person = fg.id_festivalgoer
left join ticket t on fg.id_festivalgoer = t.id_festivalgoer
where t.id_festivalgoer is null
order by p.id_person ASC;

#QUERY 5 
drop view if exists query_05;
CREATE VIEW query_05 AS
SELECT b.*
FROM band b
WHERE b.name IN (
   SELECT name
   FROM band
   GROUP BY name
   HAVING COUNT(*) > 1
);

select * from query_05;
select count(*) from query_05;
-- Total rows: 69

#QUERY 6
drop view if exists query_06;
create view query_06 as
select distinct p.*, s.*
from person p
join festivalgoer fg on p.id_person = fg.id_festivalgoer
join festivalgoer_show fgs on fg.id_festivalgoer = fgs.id_festivalgoer
join `show` sh on fgs.id_show = sh.id_show
join stage s on sh.festival_name = s.festival_name and sh.festival_edition = s.festival_edition and sh.id_stage = s.id_stage
where fg.is_gluten_free = 1 and fg.is_alcohol_free = 1 and fg.health_status = 'wasted' 
order by p.id_person ASC;

#QUERY 7
drop view if exists query_07;
CREATE VIEW query_07 AS
SELECT p.*,a.platform_name, a.followers
FROM person p
JOIN community_manager cm ON cm.id_community_manager = p.id_person
JOIN cm_account_festival caf ON caf.id_community_manager = cm.id_community_manager
JOIN account a ON a.account_name  = caf.account_name
WHERE cm.is_freelance = 1
	AND caf.festival_name = "Creamfields"
	AND a.followers >= 500000
	AND a.followers < 700000
ORDER BY cm.id_community_manager ASC;

select * from query_07;

-- Total rows:  31


#QUERY 8
drop view if exists query_08;
create view query_08 as
select p.*, count(bms.id_beerman) * 0.33 as total_litres
from person p
join staff stf on p.id_person = stf.id_staff
join beerman bm on stf.id_staff = bm.id_beerman
join beerman_sells bms on bm.id_beerman = bms.id_beerman
where festival_name = 'Primavera Sound'
group by p.id_person, p.name, p.surname, p.nationality, p.birth_date
order by total_litres DESC;

#QUERY 9
drop view if exists query_09;
CREATE VIEW query_09 AS
SELECT so.title, so.duration, st.*, ss.ordinality
FROM song so
JOIN show_song ss on ss.title = so.title
JOIN `show` s on s.id_show = ss.id_show
JOIN band b on b.name = s.band_name
JOIN stage st on st.id_stage = s.id_stage
WHERE b.name = "Rosalia";
SELECT COUNT(title) AS total_songs,
      SUM(duration) AS total_seconds
FROM query_09;
select * from query_09;

-- Total rows:  7249


#QUERY 10
drop view if exists query_10;
create view query_10 as
select distinct prov.*
from provider prov
join product_provider_bar ppb on prov.id_provider = ppb.id_provider
join bar_product bp on ppb.id_product = bp.id_product and ppb.id_bar = bp.id_bar
join product pd on bp.id_product = pd.id_product
join food f on pd.id_product = f.id_food
join festivalgoer_consumes fgc on pd.id_product = fgc.id_product
join festivalgoer fg on fgc.id_festivalgoer = fg.id_festivalgoer
join ticket t on fg.id_festivalgoer = t.id_festivalgoer
where t.festival_name = 'Tomorrowland' and f.is_veggie_friendly = 1
order by prov.id_provider ASC;

#QUERY 11
drop view if exists query_11;
CREATE VIEW query_11 AS
SELECT s.id_show,
      s.festival_name,
      s.festival_edition,
      s.band_name,
      SUM(so.duration) AS total_duration
FROM `show` s
JOIN show_song ss ON s.id_show = ss.id_show
JOIN song so ON so.title = ss.title
GROUP BY s.id_show
ORDER BY total_duration ASC;

select * from query_11;

-- Total rows:  1620


#QUERY 12
drop view if exists query_12;
create view query_12 as
select s.common_name, round((count(t.id_ticket) * 100.0 / s.capacity), 2) as capacity_percentage
from stage s 
join festival f on f.name = s.festival_name and f.edition = s.festival_edition
join ticket t on t.festival_name = f.name and t.festival_edition = f.edition
group by s.festival_name, s.festival_edition, s.common_name, s.capacity;

#QUERY 13
drop view if exists query_13;
CREATE VIEW query_13 AS
SELECT p.name, p.surname
FROM person p
JOIN festivalgoer f ON f.id_festivalgoer = p.id_person
JOIN ticket t ON t.id_festivalgoer = f.id_festivalgoer
WHERE t.festival_name = 'Primavera Sound'
HAVING COUNT(DISTINCT t.festival_edition) = (
   SELECT COUNT(DISTINCT t2.festival_edition)
   FROM ticket t2
   WHERE t2.festival_name = 'Primavera Sound'
);

select * from query_13;

-- Total rows:  1


#QUERY 14
drop view if exists query_14;
create view query_14 as
select staff_type, count_unemployed
from (
	select 'Beerman' as staff_type, count(*) as count_unemployed
	from beerman 
	where id_beerman not in (select distinct id_beerman from beerman_sells)
	
	union all
	
	select 'Bartender' as staff_type, count(*) as count_unemployed
	from bartender
	where id_bar is null
	
	union all
	
	select 'Security' as staff_type, count(*) as count_unemployed
	from security
	where id_stage is null
	
	union all
	
	select 'Community Manager' as staff_type, count(*) as count_unemployed
	from community_manager
	where id_community_manager not in (select distinct id_community_manager from cm_account_festival)
) as unemployment_report;

select * from query_14
order by count_unemployed DESC;



#QUERY 15
drop view if exists query_15;
CREATE VIEW query_15 AS
SELECT COUNT(*)
FROM person p
WHERE p.id_person IN (
   SELECT cm.id_community_manager
   FROM community_manager cm
   JOIN cm_account_festival caf ON caf.id_community_manager = cm.id_community_manager
   WHERE caf.festival_name = 'Primavera Sound'
)
OR p.id_person IN (
   SELECT s.id_staff
   FROM staff s
   JOIN `security` se ON se.id_security = s.id_staff
   WHERE se.festival_name = 'Primavera Sound'
)
OR p.id_person IN (
   SELECT b.id_beerman
   FROM beerman b
   JOIN beerman_sells bs ON bs.id_beerman = b.id_beerman
   WHERE bs.festival_name = 'Primavera Sound'
);

SELECT * FROM query_15;

-- Total rows: 1


#QUERY 16
drop view if exists query_16;
create view query_16 as
select(
    (select coalesce(sum(t.price),0)
       from ticket t
       where t.id_festivalgoer = 28857)
    +
    (select count(*) * 3
       from beerman_sells bs
       where bs.id_festivalgoer = 28857)
    +
    (select coalesce(sum(bp.unit_price),0)
       from festivalgoer_consumes fc
       join bar_product bp
         on fc.id_bar = bp.id_bar
        and fc.id_product = bp.id_product
       where fc.id_festivalgoer = 28857)
) as total_spending;






