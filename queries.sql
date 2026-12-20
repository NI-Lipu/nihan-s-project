--EventHive SQL Queries
--Database: PostgreSQL
--Table used: users, events, bookings

-- Query 1 . Booking history
select b.id as booking_id, name as attendee_name, event_id, title as event_title, tickets_booked, total_price, status from bookings as b
inner join users as u on u.id=b.attendee_id
inner join events as e on e.id=b.event_id

--Query 2 · Events with no booking history
select id as event_id, title, category from events as e
where not exists(
  select 1 from bookings as b
  where b.event_id=e.id
)

--Query 3 · Available tech events
select id as event_id, title, available_seats, price from events
where category='tech' and available_seats>0 and date>='2027-02-01 09:00:00+06'
order by date asc, id asc;

--Query 4 · Ticket sales and revenue
select e.id as event_id, title, count(*)as confirmed_bookings, sum(tickets_booked) as tickets_sold, sum(total_price) as revenue from events as e
join bookings as b on e.id=b.event_id
where status='confirmed'
group by e.id
having count(*)>2
order by revenue desc, event_id asc
