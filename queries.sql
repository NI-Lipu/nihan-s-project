--EventHive SQL Queries
--Database: PostgreSQL
--Table used: users, events, bookings

-- Query 1: Booking history
select b.id as booking_id, name as attendee_name, event_id, title as event_title, tickets_booked, total_price, status from bookings as b
inner join users as u on u.id=b.attendee_id
inner join events as e on e.id=b.event_id