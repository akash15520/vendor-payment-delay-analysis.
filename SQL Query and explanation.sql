
--#My pproach to solve the business problems#

-- before jump to our solution first we will check how data is actullay looks like 
--how many columns are there in each tables and no. of rows etc.
select * from vendors;
select * from payments;
select * from invoices;
--by runn9ing above we get to know what are in our table and an overview of our data 
-- we can count them 
select count(1) as no_of_rows from invoices;-- there are 2000 rows 
select count(1) as no_of_rows from vendors;--50 rows 
select count(1) as no_of_rows from payments;--1457 rows 

/*Now what we have to find for the business 
Vendors are complaining about late payments. The finance team wants to know how serious the delay is, 
why it happens and what to fix first.*/

-- To answer the question above, we came up with some sub-questions.
-- They help us understand what we need to do and on what basis we can
-- answer it, so the response is more logical and practical. Based on that,
-- we can make meaningful decisions to fix the problems or reduce them.

-- Q1. How serious is the late payment problem?
-- Before writing queries, we decide how to approach this question.
-- Scope: paid invoices only.
-- Late = payment date is after the due date.
select distinct i.invoice_id,i.status,datediff(DAY,p.payment_date,i.due_date) as Delay_days,i.amount from invoices i
inner join payments p on i.invoice_id=p.invoice_id
where i.status='paid' and datediff(DAY,p.payment_date,i.due_date)>=1
order by delay_days desc;

/*Here we can order by either delay days or invoice amount.
This shows the high-amount invoices, how many days late they were paid,
and how much the late payment cost.
From this we can see how serious the problem is.

How can we fix late payments?
Pay high-amount invoices on priority, because the more days late
they are paid, the higher the charges */

--2. Which vendors need attention first?
--vendors which has invoices has high amount and we make sure that there do not have late payment and see wthere theyre status is pending and 
--need to pay etc 

-- 2. Which vendors need attention first?
-- "Need attention" means the vendor has invoices that are still pending.
-- First, we check which pending invoices are overdue and their amounts.
-- Then we check which ones are close to their due date.
-- These need to be paid urgently.
-- Due days = current date - due date, so it changes every day.
-- A positive number means overdue; a negative number means days left.
-- This shows which vendors are important. For example, Gupta Solution
-- has 21 pending invoices, so we need to focus on it.
-- We can also focus on invoices with the closest due dates.
-- Depending on what we need, we can set our priorities.

with pending_payment_vendors as (
select i.invoice_id,v.vendor_name,i.amount,i.due_date,i.status from invoices i
inner join vendors v on i.vendor_id=v.vendor_id
where i.status='pending')
select vendor_name,count(invoice_id) as pending_invoices,sum(amount) as total_pending_amount,
max(datediff(day,due_date,getdate())) as max_due_date from pending_payment_vendors
group by vendor_name
order by pending_invoices desc;

-- Q3. Is the delay getting better or worse over time?
-- To check this, we look only at paid invoices.
-- We separate them into late and on-time payments.
-- Then we count the late ones and calculate the late percentage.
-- Finally, we use LAG to compare each late percentage with the previous one,
-- which shows whether the change is positive or negative.

with invoice_analysis as (
select datepart(year,i.due_date) as year, datepart(month,i.due_date) as month , count(*) as paid_count ,
sum(case when p.payment_date > i.due_date then 1 else 0 end ) as late_count, 
100.0 * sum(case when p.payment_date > i.due_date then 1 else 0 end) / count(*) as late_margin
from invoices i inner join payments p on i.invoice_id=p.invoice_id
where status='paid'
group by datepart(year,due_date),datepart(month,due_date))

select *,late_margin-lag(late_margin,1)over (order by year , month ) as month_by_month_changes from invoice_analysis;
--we can see the as we go month wise delay is getting worse so need to take necessary step.


-- Q4. Why are invoices getting stuck?
-- First, we define "stuck": an invoice that is not paid yet,
-- meaning it is either pending or on hold.
-- To find out why, we look at the hold reason on these invoices.
-- We group them by hold reason to see which reason has
-- the most invoices on hold and how much money is tied to it.
select hold_reason,status,sum(amount) as total_amount, count(distinct invoice_id) as total_invoices from invoices
where status not in ('paid') and hold_reason is not null
group by hold_reason,status
order by total_invoices desc;
-- most of invoices are stuck because of approval pending toatl 47 and it cost around 431500 so it need to given high priority 
--based on that we need to focus on it 

-- Q5. How much is still unpaid and already overdue?
-- We do not count paid invoices here, only pending and on-hold ones.
-- An invoice is overdue when the current date is past its due date
-- (current date - due date = days overdue).
-- The current date keeps changing, so this result can change too.
-- We then count the unpaid invoices and the overdue ones.


select count(*) as total_unpaid,sum(case when getdate()>due_date then 1 else 0 end) as total_overdue,
sum(amount) as total_amount , sum( case when getdate()>due_date then amount else 0 end ) as overdue_amount from invoices
where status<> 'paid';
-- Q6. Are any invoices paid twice or paid the wrong amount?
-- We look only at paid invoices.
-- First, we find duplicate paid invoices, which shows any extra payment.
-- Then, to find wrong payments, we compare the amount paid with the
-- invoice amount. The difference is the amount paid wrongly.

--6a invoice paid twice 
select invoice_number,sum(amount) as dubble_payment
from invoices
where status = 'paid'
group by  invoice_number
having count(*) > 1;
--6b wrong amount paid 
select i.invoice_id,i.amount,p.amount_paid,p.amount_paid - i.amount as difference from invoices i
inner join payments p on p.invoice_id = i.invoice_id
where i.status = 'paid'
  and p.amount_paid <> i.amount;

--7. What two or three changes should be made next month?

-- We don't need a new query here. We can answer this from the output
-- of the earlier queries.
-- 1. Give first priority to high-amount invoices that are close to
--    their payment date, and to pending ones due within the next few days.
-- 2. Look at which suppliers have more invoices and high amounts,
--    and resolve their queries first.
-- 3. Most invoices are on hold for approval, so we connect with the
--    team and send chasers for high-value pending invoices.











             



























