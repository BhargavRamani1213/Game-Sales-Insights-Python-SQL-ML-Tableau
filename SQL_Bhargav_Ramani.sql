create database Mock_3;
use Mock_3;

select * from game_information_f;

select * from sales_data_f;

#Q1. Show Game Name, Platform, and Global Sales for all games. 

select gi.name,gi.platform,sd.global_sales from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`;

#Q2. Retrieve the top 5 games based on Global Sales. 

select gi.name,sd.global_sales from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
order by sd.global_sales desc
limit 5;

#Q3. Find the total global sales for each Genre. 
select gi.genre,sum(sd.global_sales) as total_global_sales from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
group by gi.genre;

#Q4. Display the number of games released each year. 
select count(name),`Year` from game_information_f
group by `Year`;

#Q5. Find the total global sales for each Platform, but only include platforms where the total sales are greater than 100.
select gi.platform,sum(sd.global_sales) as total_sales from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
group by gi.platform 
having total_sales >100;

#Q6. Find the publishers who have released more than 100 games in total.
select publisher, count(name) from game_information_f
group by publisher
having count(name)> 100;

#Q7.Display Genre and total global sales, but only for genres that have more than 200 games.
select gi.genre,count(gi.name) as games, sum(sd.global_sales) as total_sales from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
group by gi.genre
having count(gi.name) > 200;

#Q8. Write a SQL query to find platforms where the average NA_Sales is greater than 0.3, considering only games released after 2005, and 
#display the platform, total number of games, and average NA_Sales.
select gi.platform,count(gi.name) as total_game,avg(sd.na_sales) as average_NA_Sales  from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
where `Year`> 2005
group by gi.platform
having avg(sd.na_sales) > 0.3;

#Q9. Find the publishers who have released more than 50 games on the PS2 platform, and show their total JP_Sales.
select gi.platform, gi.publisher, count(gi.name) as games, sum(sd.jp_sales) as total_JP_Sales  from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
where gi.platform = 'PS2'
group by gi.publisher
having count(gi.name) > 50;

#Q10. Find the genres where the average EU_Sales is greater than 0.15, considering only games released between 2000 and 2010. 
select gi.genre,avg(sd.eu_sales) as average_EU_Sales from game_information_f as gi join sales_data_f as sd on gi.`Rank`=sd.`Rank`
where gi.`Year`between 2000 and 2010
group by gi.genre
having avg(sd.eu_sales) > 0.15;


