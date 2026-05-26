 ============================================
-- CATEGORY 1: LAG AND LEAD (Types 1-5)
-- ============================================
   
 --> Type 3 using single query 
 select a.aircraft_code,
 sum(t.amount) as current_airport_revenue,
 lag(sum(t.amount)) over(order by sum(t.amount) desc) as previous_airport_revenue
 from ticket_flights t 
 join flights f 
 on t.flight_id = f.flight_id 
 join aircrafts a 
 on a.aircraft_code = f.aircraft_code
 group by a.aircraft_code

--> Type 4 using single query 
 select book_ref,
 count(passenger_id) as passenger_count, 
 lag(count(passenger_id))  over (order by count(passenger_id)) as previous_passenger_count 
 from tickets 
 group by book_ref 

 --> Type 5 using single query 
select f.flight_id, f.departure_airport,
sum(t.amount) as current_flight_revenue, 
lead(sum(t.amount)) over(order by sum(t.amount) desc) as next_flight_revenue 
from ticket_flights t  
 join flights f 
 on t.flight_id = f.flight_id 
 group by f.flight_id, f.departure_airport
   
 ============================================
-- CATEGORY 2 : RUNNING TOTAL (Types 6-10) 
-- ============================================

 --> type 6 using CTE 
 with revenue as 
 ( select t.ticket_no, f.scheduled_departure, 
    sum(t.amount) as ticket_revenue
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    group by t.ticket_no, f.scheduled_departure
 ) 
 select ticket_no, scheduled_departure, 
 sum(ticket_revenue) over(order by ticket_revenue desc) 
 from revenue 

--> type 7 using CTE 
 with running_revenue as 
 (
    select f.flight_id , f.departure_airport, 
    sum(t.amount) as total_revenue
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    group by f.flight_id , f.departure_airport
 ) 
 select flight_id , departure_airport,
 sum(total_revenue) over (partition by departure_airport order by total_revenue desc) as running_total_revenue 
 from running_revenue 

--> Type 8  using Single Query 
 select book_date, 
 sum (total_amount) as booking_amount ,
 sum(total_amount) over ( order by book_date desc) as total_booking_amount
 from bookings 
 group by book_date, total_amount

 --> Type 9 using Subquery
 select t.ticket_no, t.scheduled_departure, 
 count(t.passenger_count) over(order by t.scheduled_departure desc) as running_passenger_count 
 from 
 (
    select t.ticket_no, f.scheduled_departure, 
    count(t.passenger_id) as passenger_count 
    from tickets t 
    join ticket_flights tf
    on tf.ticket_no = t.ticket_no 
    join flights f 
    on tf.flight_id = f.flight_id 
    group by  t.ticket_no, f.scheduled_departure
 )t 

 --> Type 10 using Subquery 
 select t.model,
sum(t.highest_revenue) over(order by t.highest_revenue) as cummulative_revenue 
 from 
 (
    select a.model,
    sum(tf.amount) as highest_revenue
    from ticket_flights tf
    join flights f 
    on tf.flight_id = f.flight_id 
    join aircrafts a 
    on a.aircraft_code = f.aircraft_code
    group by a.model 
 )t 
      
 ============================================
-- CATEGORY 3: MOVING AVERAGE (Types 11 - 15 ) 
-- ============================================

 --> type 11 using CTE 
 with revenue as 
 (
    select f.flight_no, f.scheduled_departure,
    sum(tf.amount) as total_revenue 
    from ticket_flights tf
    join flights f 
    on tf.flight_id = f.flight_id 
    group by f.flight_no, f.scheduled_departure
 ) 
 select flight_no, scheduled_departure, 
 round(avg(total_revenue) over (order by scheduled_departure desc 
                     rows between 2 preceding and current row),2) as moving_avg_revenue 
                     from revenue 

--> Type 12 with subquery 
select t.flight_id, t.scheduled_departure, 
round(avg(t.avg_passenger_count) over(order by t.scheduled_departure desc 
                                 rows between 4 preceding and current row), 2)   as moving_avg_revenue 
from 
(
    select f.flight_id, f.scheduled_departure, 
    count(t.passenger_id) as avg_passenger_count
    from tickets t 
    join ticket_flights tf
    on tf.ticket_no = t.ticket_no 
    join flights f 
    on tf.flight_id = f.flight_id 
    group by f.flight_id , f.scheduled_departure   
)t 
--> Type 13 with CTE 
with revenue as 
 (
    select f.flight_id, f.departure_airport,  f.scheduled_departure, 
    avg(tf.amount) as avg_revenue 
    from ticket_flights tf
    join flights f 
    on tf.flight_id = f.flight_id 
    group by f.flight_id, f.departure_airport, f.scheduled_departure
 ) 
   select flight_id, departure_airport, scheduled_departure, 
   round(avg(avg_revenue) over (partition by departure_airport order by scheduled_departure
                          rows between 1 preceding and current row), 2) as moving_avg_revenue 
    from revenue 

 --> Type 14 with subquery 
select t.book_ref, t.book_date,
round(avg(avg_booking_amount) over (order by t.book_date
                                   rows between 3 preceding and current row), 2) as moving_avg_revenue
from 
 (
    select book_ref, book_date, 
    avg(total_amount) as avg_booking_amount 
     from bookings 
     group by  book_ref, book_date
 )t 

--> Type 15 with CTE 
with revenue as 
(
    select a.model,
    avg(t.amount) as avg_ticket_revenue 
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    join aircrafts a 
    on a.aircraft_code = f.aircraft_code
    group by a.model
) 
select model, 
round(avg(avg_ticket_revenue) over (order by model 
                                   rows between 3 preceding and current row), 2) as moving_avg_revenue
 from revenue
     
 ============================================
-- CATEGORY 4: MOVING AVERAGE (Types 16 - 20) 
-- ============================================ 

--> Type 16 with Sub Query 
select * 
from
(
    select f.flight_id, f.flight_no,
     sum(tf.amount) as highest_revenue,
     dense_rank () over (order by sum(tf.amount) desc) as rnk 
    from ticket_flights tf
    join flights f 
    on tf.flight_id = f.flight_id 
    group by  f.flight_id, f.flight_no
)
where rnk <= 3 

--> Type 17 with subquery 
select * 
from
(
    select f.flight_id, f.flight_no, f.departure_airport, 
     sum(tf.amount) as total_revenue,
     dense_rank () over (partition by  f.departure_airport order by  sum(tf.amount) desc) as rnk 
    from ticket_flights tf
    join flights f 
    on tf.flight_id = f.flight_id 
    group by  f.flight_id, f.flight_no, f.departure_airport
)
where rnk <= 2 

--> Type 18 with CTE 
with revenue as 
(
    select a.model,
    sum(t.amount) as lowest_total_revenue, 
    dense_rank() over (order by sum(t.amount) asc) as rnk
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    join aircrafts a 
    on a.aircraft_code = f.aircraft_code
    group by a.model
) 
select model, lowest_total_revenue
 from revenue
 where rnk <= 1 
  order by lowest_total_revenue 

--> Type 19 with CTE 
with Airport_name as 
 (
    select a.airport_name,  
    sum(t.amount) as total_revenue
     from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
     join airports a 
     on a.airport_code =  f.departure_airport 
     group by  a.airport_name, f.flight_id 
 ) 
 select airport_name, total_revenue, 
 dense_rank() over (order by total_revenue desc) as rnk
 from Airport_name 

 --> Type 20 with subquery
 select t.flight_id, t.model, t.highest_revenue
  from
  ( 
    select a.model, f.flight_id, 
    sum(t.amount) as highest_revenue,
    dense_rank() over (partition by a.model order by  sum(t.amount) desc) as rnk 
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    join aircrafts a 
    on a.aircraft_code = f.aircraft_code
    group by  a.model, f.flight_id
  )t 
  where rnk<= 2
 ============================================
-- CATEGORY 5: ADVANCED WINDOW QUESTIONS (Types 16 - 20) 
-- ============================================ 

--> Type 21  with CTE 
with  flight_revenue as 
(
    select f.flight_id,
     sum(t.amount) as total_revenue
     from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    group by  f.flight_id
), 
running_revenue as 
(
     select flight_id,
     sum(total_revenue) over(order by total_revenue desc) as running_total_revenue
     from flight_revenue
), 
avg_revenue as 
(
    select flight_id, 
    round(avg(total_revenue) over(order by total_revenue desc 
                                 rows between 1 preceding and current row), 2) as moving_avg_revenue 
    from flight_revenue
)  
  select f.flight_id, f.total_revenue, r.running_total_revenue, av.moving_avg_revenue
   from  flight_revenue f
   join running_revenue r 
   on  f.flight_id = r.flight_id 
    join avg_revenue av 
    on av.flight_id =  r.flight_id  

--> Type 22 with CTE 
with revenue as 
(
    select a.airport_name,  f.flight_id,  
    sum(t.amount) as current_revenue
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    join airports a 
    on a.airport_code = f.departure_airport 
    group by a.airport_name,  f.flight_id 
)  
select airport_name, flight_id, current_revenue, 
lag(current_revenue) over (partition by airport_name order by current_revenue desc) as previous_revenue, 
current_revenue - lag(current_revenue) over (partition by airport_name order by current_revenue desc) as
                revenue_difference 
 from revenue 

 --> Type 23 with CTE 
 with revenue as 
(
    select a.model,  
    sum(t.amount) as total_revenue
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    join aircrafts a 
    on a.aircraft_code = f.departure_airport 
    group by a.model
)  
select model, total_revenue,
round(
    ( total_revenue * 100) / sum(total_revenue) over (), 2) as percentage_contribution   
  from revenue 

--> Type 24 with CTE 
with revenue as 
 ( 
    select f.flight_id, 
    sum(t.amount) as total_revenue
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    group by f.flight_id 
)  
select flight_id , total_revenue,
round(
    ( total_revenue * 100) / sum(total_revenue) over (order by total_revenue), 2) as cummulative_revenue_percentage 
  from revenue

  --> Type 25 with CTE 
  with revenue as 
   ( 
    select f.flight_id, 
    avg(t.amount) as total_revenue
    from ticket_flights t 
    join flights f 
    on t.flight_id = f.flight_id 
    group by f.flight_id  
    ) 
    select * 
     from revenue
    where total_revenue > 
     (
        select avg (total_revenue) 
         from revenue
     ) 






  







 























