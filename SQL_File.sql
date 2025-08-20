create database blinkitdb;
use blinkitdb;
select * from blinkit_grocery_data;

select count(*) from blinkit_grocery_data;
select distinct(Item_Fat_Content) from blinkit_grocery_data;

select * from blinkit_grocery_data;
select distinct(Item_Fat_Content) from blinkit_grocery_data;

SET SQL_SAFE_UPDATES = 0;

UPDATE blinkit_grocery_data
SET Item_Fat_Content = 
    CASE 
        WHEN Item_Fat_Content = 'LF' THEN 'Low Fat' 
        WHEN Item_Fat_Content = 'reg' THEN 'Regular' 
        ELSE Item_Fat_Content 
    END;


select cast(sum(Sales)/100000 as decimal(10,2)) Total_sales_in_million from blinkit_grocery_data;
select cast(avg(sales) as decimal(10,2)) Avg_Sales from blinkit_grocery_data;
select count(*) Num_of_items from blinkit_grocery_data;
select cast(sum(Sales)/100000 as decimal(10,2)) Total_sales_of_low_fat from blinkit_grocery_data
where Item_Fat_Content = "Low Fat";

select cast(avg(Rating) as decimal(10,2)) Avg_Rating from blinkit_grocery_data;

select Item_Fat_Content , 
concat(cast(sum(Sales)/1000 as decimal (10,2)), " k") as Total_sales , 
cast(avg(Rating) as decimal(10,2)) as avg_sales,  
count(Item_Fat_Content) as total_count
from blinkit_grocery_data
-- where Outlet_Establishment_Year = 2022
group by Item_Fat_Content
order by Total_sales desc;

select Item_Type , 
cast(sum(Sales) as decimal (10,2)) as Total_sales , 
cast(avg(Rating) as decimal(10,2)) as avg_sales,  
count(Item_Type) as total_count
from blinkit_grocery_data
-- where Outlet_Establishment_Year = 2022
group by Item_Type
order by Total_sales desc limit 5;

select Outlet_Location_Type , Item_Fat_Content,
cast(sum(Sales) as decimal (10,2)) as Total_sales , 
cast(avg(Rating) as decimal(10,2)) as avg_sales,  
count(Item_Type) as total_count
from blinkit_grocery_data
-- where Outlet_Establishment_Year = 2022
group by Outlet_Location_Type , Item_Fat_Content
order by Total_sales desc ;

select * from blinkit_grocery_data;

select Outlet_Location_Type , Item_Fat_Content,
cast(sum(Sales) as decimal (10,2)) as Total_sales
from blinkit_grocery_data
group by Outlet_Location_Type , Item_Fat_Content
order by Total_sales desc ;

select Outlet_Establishment_Year , cast(sum(Sales)/100000 as decimal (10,2)) Total_sales_in_million 
from blinkit_grocery_data 
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year;

select distinct(Outlet_Size) from blinkit_grocery_data;

select Outlet_Size, cast(sum(Sales) as decimal (10,2)) total_sales ,
concat(cast((sum(Sales)*100/sum(sum(Sales))over())as decimal (10,2)) , " %") percentage_total_sales
from blinkit_grocery_data 
group by Outlet_Size;

select Outlet_Location_Type , cast(sum(Sales) as decimal (10,2)) Total_sales ,
cast(avg(Sales) as decimal (10,2)) avg_sales,
cast(avg(Rating) as decimal (10,2)) Avg_rating,
count(*) as No_of_sales
from blinkit_grocery_data 
group by Outlet_Location_Type 
order by Outlet_Location_Type;

select Outlet_Type , cast(sum(Sales) as decimal (10,2)) Total_sales ,
concat(cast((sum(Sales)*100/sum(sum(Sales))over())as decimal (10,2)) , " %") percentage_total_sales,
cast(avg(Sales) as decimal (10,2)) avg_sales,
cast(avg(Rating) as decimal (10,2)) Avg_rating,
count(*) as No_of_sales
from blinkit_grocery_data 
group by Outlet_Type 
order by Total_sales desc;

select distinct(Item_fat_content) from blinkit_grocery_data;
select * from blinkit_grocery_data;