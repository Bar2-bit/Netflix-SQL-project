---- netflix project
drop   table if exists netflix
 create table netflix(
 show_id varchar(10),	 
 type	varchar(10),
 title	varchar(150),
 director varchar(220),	
 casts	varchar(1000),
 country varchar(150),	
 date_added	varchar(50),
 release_year int,
 rating	 varchar(10),
 duration varchar(15),	
 listed_in	varchar(100),
 description varchar(280)
);	
 
select* from netflix;
select count(*) as total_content
from netflix;
select distinct  type
from netflix;
---15 Business problems
---q1 count the number of movies vs tv show
select
type,
count(*) as total_content
from netflix
group by type;
----- q2  find the most common rating for movies and tv show
select
type, 
rating
from
(
select
type,
rating,
count(*),
rank()over(partition by type order by count(*)desc) as ranking
from netflix
group by 1,2
)as t1
where ranking =1;
---- q3 list all the movie released in a specific year(e.g ..2020)
select *
from netflix
where
    type='movie'
	and
	release_year= 2020;
	--- q4  find the top 5 countries with the most content on netflix
	select
	unnest(string_to_array(country,',')) as new_country,
	count(show_id) as total_content
	from netflix
	group by 1
	order by 2 desc
	limit 5;
	--- q5 identify the longest movie
	select 
	*
	from netflix
	where
	type ='movie'
	and
	duration=(select max (duration)from netflix);
	---q6  find the  content added the last 5 years
	select 
	*
	from netflix
	where
	 to_date(date_added,'month,DD,YYYY')  >= current_date -interval '5years';
	 
	 ----q7 find all  the movies/tv shows by director'Rajiv chilaka'
	 select*
	 from netflix
	 where director like '%Rajiv Chilaka%';
	 ---q8 list all tv shows with more than 5 seasons
	 select
	 *
	 
	 from netflix
	 where 
	     type='TV Show'
		 and
		split_part(duration,' ',1):: numeric > 5 ;
	-- q9 count the number of content items in each genre
	select
	unnest (string_to_array(listed_in,',')) as genre,
	
	count(show_id) as total_content
	from netflix
	group by 1;
	---q10 find each year and the average numbers of content released by India . Return top 5years with the highest avg content
	released
	
  
  select
       extract(year from to_date(date_added,'month DD,YYYY')) as year,   
      count(*) as yearly_content,
	 round(
	 count(*)::numeric/(select count(*) from netflix where country='India')::numeric*100,2) as avg_content_per_year
	from netflix
	where 
	country='India'
	group by 1;
----- q11  list all movies are documentaries
     select
	 *
	 from netflix
	 where 
	  type='MOvies'
	  and
	 listed_in Ilike'%documentraries%';
----- q12 find all the content without a director
    select
	*
	from netflix
	where director is Null;
---- q13 find how many movies actor'Salman Khan' appeared in last 10 years
	select*
	from netflix
	where
	casts Ilike'%Salman Khan%'
	and
	release_year>extract(year from current_date)-10
-----q14  find the top 10 actors who have appeared in the highest number of movies produced in India
select
unnest(string_to_array(casts,',')) as actors,
count(*)as total_content
from netflix
where country ILIKE '%India'
group by 1
order by 2 desc
limit 10
-----q15 categorize the content based on the presence of the keywords'kills' and'violence' in the description 
field .Label content containing these keywords as'Bad' and all other content as'Good'.Count how many items fall into each category
with new_table as (
select
*,
case
when 
     description Ilike'%skill%' or
     description Ilike'%violence%'then 'bad_content'
	 else 'Good_content'
	 end category
from netflix
)
select
category,
count(*) as total_content
from new_table
group by 1;
	
	

 