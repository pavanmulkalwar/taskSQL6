select * from customer

select * from sales

select * from product

-- perfom all type of where query in sales table 		

select * from sales where ship_mode='Second Class'

select * from sales where id< 20 and qty<=5;

select order_id,order_date,ship_date from sales where id< 20 and qty<=5;

select * from sales where id between 20 and 40;

select * from sales where profit > 1000 or ship_mode='Second Class';

select * from sales where profit < 5 and  qty='2';

select * from sales where order_date between '2013-01-01' and '2017-12-31' limit 10;

select * from sales where qty in(2,3);

select * from sales where qty not in(2,3);

select * from sales where  ship_mode NOT IN('Second Class','Standard Class');

select * from sales where id<30 and qty>5 order by id;

select * from sales where qty >3 order by id desc limit 10;