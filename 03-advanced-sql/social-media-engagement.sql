/*
Seminar 5
Submitted By -
ANNA VILACÍS – 286004
MARC VIDAL – 285170


DECLARATION OF USE OF ARTIFICIAL INTELLIGENCE
*** The IA tools were used to help us with syntax debugging errors  
and for thecearly understanding of the statements of the seminar ***
*/ 


/* Exercise 12 */

select 
	l.post_id,
    count(*) as like_count, 
    p.content
from likes l
join posts p on l.post_id = p.id
where p.content LIKE '%Seminar%'
group by l.post_id, p.content;


/* Exercise 13 */

select 
	u.id, u.username, avg(post_likes.total_likes) as average_of_likes
from users u
left join posts p on u.id = p.user_id
left join 
	(select l.post_id, count(l.id) as total_likes
	from likes l 
	group by l.post_id) as post_likes on p.id = post_likes.post_id
group by p.user_id, u.username
order by u.id asc;


/* Exercise 14 */

select u.username, u.email
from users u 
left join (
    select following_id as following, COUNT(*) as followers_count
    from Followers f
    group by following_id
) f on u.id = f.following
left join (
    select follower_id as followers, COUNT(*) as following_count
    from Followers g
    group by follower_id
) g on u.id = g.followers
where f.followers_count  > g.following_count;


/* Exercise 15 */

select p.id as post_id, 
	count(l.id) as like_count,
    count(c.id) as comment_count
from posts p
join users u on u.id = p.user_id 
left join likes l on l.post_id = p.id 
left join comments c on c.post_id = p.id 
where u.username = 'John'
  and month(p.post_date) = 11
group by p.id;


/* Exercise 16 */

drop view if exists UserEngagement;

create view userEngagement as
select u.id,
    u.username, 
    coalesce(likes_per_post.avg_likes,0) as avg_likes_per_post, 
    coalesce(comments_per_post.avg_comments, 0) as avg_comments_per_post,
    coalesce(followers.count_followers, 0) as num_followers,
    coalesce(following.count_following, 0) as num_following
from users u
left join (
    select p.user_id, avg(l.like_count) as avg_likes
    from posts p
    left join (
        select post_id, count(*) as like_count
        from likes
        group by post_id
    ) l on l.post_id = p.id
    group by p.user_id
) likes_per_post on likes_per_post.user_id = u.id
left join (
    select p.user_id, avg(c.comment_count) AS avg_comments
    from posts p
    left join(
        select post_id, count(*) AS comment_count
        from comments
        group by post_id
    ) c on c.post_id = p.id
    group by p.user_id
) comments_per_post ON comments_per_post.user_id = u.id
left join (
    select following_id AS user_id, count(*) AS count_followers
    from Followers
    group by following_id
) followers on followers.user_id = u.id
left join(
    select follower_id AS user_id, count(*) AS count_following
    from Followers
    group by follower_id
) following on following.user_id = u.id;

select * from UserEngagement;
