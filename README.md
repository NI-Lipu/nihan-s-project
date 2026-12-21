# EventHive — Database Design & SQL Queries

## Project Overview
EventHive is a PostgreSQL database project for an event booking platform.
It stores users, events, and bookings, and answers practical questions such as which events have never received a booking, how many tickets have been sold, and how much revenue each popular event has generated.

The project shows relational design (primary keys, foreign keys, constraints) together with the four core SQL query types: joins, existence checks, filtering and grouping.

---

## Design Considerations
- The database has three tables: users, events and bookings.
- One user can organize multiple events, and one event belongs to exactly one organizer.
- One user can make multiple bookings, and one event can receive multiple bookings. The many-to-many relationship between users and events is handled through the bookings table.
- User roles use a CHECK constraint with attendee as the default role. Both attendees and organizers can book events.
- Booking statuses use a CHECK constraint and allow only confirmed or cancelled.
- An organizer cannot book their own event.
- Passwords are stored as hashes, never as plain text.
- Every table has `created_at` and `updated_at` timestamps that fill in automatically.
- SQL keywords are written in UPPERCASE and every table has a short alias to keep the queries readable.

---

## Database Tables

### Users Table
Stores the people who use the EventHive system.

Attributes:
- id (Primary Key, auto-generated)
- name (required)
- email (Unique, required)
- password (required, hashed)
- role (attendee or organizer, default attendee)
- created_at, updated_at

---

### Events Table
Stores the Events.

Attributes:
- id (Primary Key, auto-generated)
- title (required, not unique because two editions can share a title)
- description (required)
- category (required)
- date (date and time)
- location (required)
- total_seats (total_seats)
- available_seats (available_seats >= 0 AND available_seats <= total_seats)
- price (price>=0)
- organizer_id(Foreign Key referencing Users)
- created_at, updated_at

---

### Bookings Table
Stores users booking data. It links Users and Events.

Attributes:
- id (Primary Key, auto-generated)
- event_id (Foreign Key referencing Events)
- attendee_id (Foreign Key referencing Users)
- tickets_booked
- total_price(tickets_booked*price)
- status (confirmed or cancelled, default confirmed)
- created_at, updated_at

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|:---:|:---:|---|
| User organizes events | 1:N | N:1 | An organizer can run zero or more events. Each event has one organizer. |
| User makes bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Event receives bookings | 1:N | N:1 | An event can have zero or more bookings. Each booking is for one event. |

---

## ERD
[EventHive ERD](https://drawsql.app/teams/niamul-islam/diagrams/eventhive)

---

## queries.sql Explanation

All four queries are written in the queries.sql file, in order, and each one is labelled with a comment.

---

### Query 1: Booking history
Requirement:  
Show the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest.

Explanation:  
I use INNER JOIN to connect the bookings table with users and events. This gives me the attendee's name and event title. Both confirmed and cancelled bookings are included. ORDER BY b.id ASC sorts the bookings from lowest ID to highest.

---

### Query 2: Events with no booking history
Requirement:  
Find events that have never received a booking.

Explanation:  
For each event, the inner SELECT checks whether any booking exists for it.
NOT EXISTS keeps the event only when no booking is found.
Even cancelled bookings count as booking history, so those events are not included.

---

### Query 3: Available tech events
Requirement:  
Find events in the tech category that have at least one available seat and start on or after 1 February 2027 at 09:00 in Dhaka (2027-02-01 09:00:00+06).

Explanation:  
Three conditions are joined with AND: the category is tech, available seats are above zero, and the event date is on or after the given date and time.
Events with no available seats or an earlier start time are filtered out.
The results are sorted by event date, then by event ID, both in ascending order.

---

### Query 4: Ticket sales and revenue
Requirement:  
Show events with more than two confirmed bookings

Explanation:  
WHERE removes cancelled bookings before grouping.
GROUP BY e.id creates one group for each event, keeping events with the same title separate.
HAVING COUNT(*)> 2 keeps only events with more than two confirmed bookings. COUNT counts bookings, and SUM calculates total tickets sold and revenue.
Finally, the results are sorted by revenue (highest first), then by event ID (lowest first).

---

## Key Features
- Clean three-table design with proper keys and constraints
- Use of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT and SUM
- Queries tested in PostgreSQL using Beekeeper Studio against a sample dataset (5 users, 7 events, 15 bookings).

---

## Viva Video
[https://drive.google.com/drive/folders/1J7LOjfM-9y7SoDliviSmCQgX5WPm7p1c](https://drive.google.com/drive/folders/1J7LOjfM-9y7SoDliviSmCQgX5WPm7p1c)

---

## Conclusion
EventHive shows how an event booking platform can be modelled with three related tables and queried using joins, existence checks, filters, and grouped reports to track bookings, ticket sales, and event revenue.