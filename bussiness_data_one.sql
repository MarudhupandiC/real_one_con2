
-- use big_data
-- show tables

-- select * from customers
-- select * from customer_visits
-- select * from follow_ups

-- select  * from follow_ups
 
--  insert into follow_ups (
--  followup_id,
--  visit_id,
--  f_date,
--  f_status,
--  remarks
--  ) values (
--  27, 101, '2026-03-11', 'booked sonet', 'his wife prefers to sonet due to her thought looks good'
--  ), (
--  28, 104, '2026-03-11', 'shown intrest', 'he coming back to consider now venue
--  but his family prefers tata PUNCH'
--  ), (
--  29, 107, '2026-03-11', 'semistrated', 'she is not responding properly and i am waiting for his words'
--  ), (
--  30, 109, '2026-03-11', 'intrested', 'i have intimae him that venue price were increased'
--  ), (
--  31, 111, '2026-03-11', 'lost', 'he told me that decided mahindra THAR'
--  ), (
--  32, 112, '2026-03-11', 'intrested', 'plan schedulled for the drive on thursday'
--  )

-- select * from customer_visits

 -- select * from follow_ups
 -- select count(followup_id) from follow_ups
 
--  insert into follow_ups (
--  followup_id, visit_id,
--  f_date, f_status,
--  remarks
--  ) values (
--  33, 102, '2026-03-17', 'semistrated', 'he does not attend the call when i tries thries the time'
--  ), (
--  34, 107, '2026-03-17', 'closed', 'she did not preffer ourcar because of vehicle non availabilty plant'
--  ), (
--  35, 108, '2026-03-17', 'lost', 'he was chooesed TATA nexon due to he feels stability wise hyundai is not good'
--  ), (
--  36, 112, '2026-03-17', 'intrested','due to fuel unavailable concern td does 
--  not completed yet and waiting for his appoinment'
--  )


-- select customer_name, f_status, remarks
-- from customers 
-- join customer_visits 
-- on customers.customer_id = customer_visits.customer_id
-- join follow_ups 
-- on customer_visits.visit_id = follow_ups.visit_id
-- where follow_ups.f_status = 'intrested'
-- order by customer_name, remarks desc

-- set sql_safe_updates = 0
-- update follow_ups set f_status = 'interested' 
-- where f_status = 'intrested'

-- show tables
-- select * from followups

-- insert into followups(
-- followup_id, visit_id, f_date, f_status,
-- remarks
-- ) values (
-- 37, 116, '2026-03-18', 'closed', 'he said to me that i have postponed the purchase plan now'
-- )

-- insert into followups(
-- followup_id, visit_id, f_date, f_status,
-- remarks
-- ) values(
-- 38, 117, '2026-03-18', 'semistrated', 'he asking so much offer for venue and may take time to buy'
-- )


-- insert into followups (
-- followup_id, visit_id, f_date, f_status,
-- remarks
-- ) values ( 
-- 39, 113, '2026-03-18', 'closed', 'not responding properly while i tried more than 3 times'
-- ), (
-- 40, 110, '2026-03-18', 'closed', 'he is not responding well and did cut the call when i try'
-- )

-- insert into followups (
-- followup_id, visit_id, f_date, f_status,
-- remarks
-- ) values (
--  41, 117, '2026-03-18', 'interested', 
-- 'he is planning to book the car on coming sunday 22.03' )

-- select count(*) from results where booking_status = 'booked'
-- select count(*) as total_visits from visits

-- select * from visits
-- select count(distinct visit_id) as unique_customers from visits

-- select 
-- visit_id, 
-- count(*) as followup_count
-- from followups 
-- where f_status = 'lost'
-- group by visit_id

-- select 
-- count(*) from followups
-- where f_status = 'lost'

-- select 
-- avg(followup_count) 
-- from (
-- select 
-- visit_id,
-- count(*) followup_count
-- from followups
-- where f_status = 'lost'
-- group by visit_id
-- )s

-- select 
-- visit_id,
-- count(*) as followup_count
-- from followups
-- where f_status = 'lost'
-- group by visit_id

-- select * from visits

-- select 
-- visits.intent,
-- count(*) as lost_count
-- from followups
-- join visits 
-- on followups.visit_id = visits.visit_id
-- where followups.f_status = 'lost'
-- group by visits.intent

-- select 
-- visits.objection,
-- count(*) as lost_count
-- from followups
-- join visits 
-- on followups.visit_id = visits.visit_id
-- where followups.f_status = 'lost'
-- group by visits.objection

-- select 
-- visits.model,
-- count(*) as lost_count
-- from followups 
-- join visits 
-- on followups.visit_id = visits.visit_id
-- where followups.f_status = 'lost'
-- group by visits.model

-- insert into visits (
-- visit_id, customer_id, dateof, typeof, model, budjet, intent, objection, 
-- confidence, decision, drive, exchangein
-- ) values (
-- 119, 19, '2026-03-21', 'walk in', 'venue DCT','11-14L','medium' ,'price', 4, 'warm', 'no', 'no'
-- )

-- select * from followups
 -- select count(visit_id) from followups
--  insert into followups (
--  followup_id, visit_id, f_date, f_status, remarks
--  ) values (
--  42, 119, '2026-03-21', 'interested', 'he said discuss with family and decide for purchase'
--  ), (
--  43, 102, '2026-03-21', 'closed', 'not attending my call and no responce so i choosed close the lead'
--  ), (
--  44, 114, '2026-03-21', 'interested', 'he will call me once he consider to drive the car i20'
--  ), (
--  45, 115, '2026-03-21', 'interested', 'this week planned to go bangalore so coming week plan for drive'
--  ), (
--  46, 117, '2026-03-21', 'semistrated', 'he will not coming to showroom because of asking much offer'
--  )

-- select * from results

-- select avg(something) as average_followup
-- from (
-- select visit_id, count(*) as something
-- from followups
-- group by visit_id
-- ) s

-- select * from followups where visit_id = 102
-- select * from followups

-- select remarks, f_status from followups
-- where visit_id = 119

-- desc results
-- alter table results modify follow_up_required varchar(100)


-- insert into customers (
--  customer_id, customer_name, phone_no, age, 
-- location, occupation, repeat_customer
-- ) values (
-- 23, 'Mr.praveen', '74016 32834', 30, 
-- 'velacherry', 'nil', true
-- )


-- insert into visits (
-- visit_id, customer_id, dateof, typeof, model,
-- budjet, intent, objection, confidence, decision, drive, exchangein
-- ) values (
-- 123, 23, '2026-03-29', 'walk in', 'new exter', '10-12L', 'medium',
-- 'price', 3, 'warm', 'yes', 'no'
-- )


-- select * from customers

-- select customers.customer_name, visits.visit_id 
-- from followups 
-- join visits 
-- on followups.visit_id = visits.visit_id
-- join customers 
-- on visits.customer_id = customers.customer_id
-- where f_status in ('closed', 'lost') 


