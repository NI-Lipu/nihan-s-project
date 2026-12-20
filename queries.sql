--EventHive SQL Queries
--Database: PostgreSQL
--Table used: users, events, bookings

-- Query 1 . Booking history
SELECT
  b.id AS booking_id,
  name AS attendee_name,
  event_id,
  title AS event_title,
  tickets_booked,
  total_price,
  status
FROM
  bookings AS b
  INNER JOIN users AS u ON u.id = b.attendee_id
  INNER JOIN events AS e ON e.id = b.event_id
ORDER BY
  b.id ASC

--Query 2 · Events with no booking history
SELECT
  id AS event_id,
  title,
  category
FROM
  events AS e
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      bookings AS b
    WHERE
      b.event_id = e.id
  )
ORDER BY
  e.id ASC

--Query 3 · Available tech events
SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats > 0
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY
  date ASC,
  id ASC;

--Query 4 · Ticket sales and revenue
SELECT
  e.id AS event_id,
  title,
  count(*) AS confirmed_bookings,
  sum(tickets_booked) AS tickets_sold,
  sum(total_price) AS revenue
FROM
  events AS e
  JOIN bookings AS b ON e.id = b.event_id
WHERE
  status = 'confirmed'
GROUP BY
  e.id
HAVING
  count(*) > 2
ORDER BY
  revenue DESC,
  event_id ASC
