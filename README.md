
# EventHive – Event Booking System

## Project Overview

EventHive is a PostgreSQL database project designed to manage users, events, and ticket bookings. It helps organizers track booking history, available events, ticket sales, and revenue.

The project demonstrates relational database design using primary keys, foreign keys, constraints, and SQL queries involving joins, existence checks, filtering, and grouping.

---

## Design Considerations

- The database consists of three tables: users, events, and bookings.
- Primary keys use the SERIAL data type.
- Both attendees and organizers can book tickets, but organizers cannot book their own events.
- A user can book the same event multiple times.
- Different events can have the same title.
- User roles and booking statuses use "check" constraints.
- Booking totals are stored based on the ticket price at the time of booking.
- Available seats must remain between zero and the total seat capacity.
- Cancelled bookings remain in the booking history but are excluded from ticket sales and revenue.
- Every table has created_at and updated_at timestamps with default values of NOW().
- SQL keywords are written in lowercase, and full table names are used.

---

## Database Tables

### Users Table

Stores information about attendees and organizers.

Attributes:

- id (Primary Key, SERIAL)
- name (required)
- email (unique, required)
- password (required, hashed)
- role (attendee or organizer, default attendee)
- created_at, updated_at

---

### Events Table

Stores information about events created by organizers.

Attributes:

- id (Primary Key, SERIAL)
- title (required, duplicate titles allowed)
- description (required)
- category (required)
- date (required, date and time with time zone)
- location (required)
- total_seats (greater than zero)
- available_seats (between zero and total_seats)
- price (non-negative, two decimal places)
- organizer_id (Foreign Key referencing users)
- created_at, updated_at

---

### Bookings Table

Stores ticket booking information and connects users with events.

Attributes:

- id (Primary Key, SERIAL)
- event_id (Foreign Key referencing events)
- attendee_id (Foreign Key referencing users)
- tickets_booked (greater than zero)
- total_price (non-negative, two decimal places, stored at booking time)
- status (confirmed or cancelled, default confirmed)
- created_at, updated_at

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|---|---|---|
| Users → Events | 1:N | N:1 | An organizer can organize zero or more events. Each event belongs to one organizer. |
| Users → Bookings | 1:N | N:1 | A user can make zero or more bookings. Each booking belongs to one user. |
| Events → Bookings | 1:N | N:1 | An event can receive zero or more bookings. Each booking belongs to one event. |
| Users ↔ Events | M:N | M:N | A user can attend many events, and an event can have many attendees through the bookings table. |

---

## ERD

[EventHive Entity Relationship Diagram](https://drawsql.app/teams/sanzida-alam-sinthia/diagrams/eventhive-erd#)

---

## queries.sql Explanation

All four SQL queries are written in the queries.sql file in order, with each query identified by a comment.

---

### Query 1: Retrive booking history, using "INNER JOIN"

**Requirement:**

Show every booking with the attendee's name, event information, ticket quantity, original booking total, and status.

**Explanation:**

The bookings table is joined with the users and events tables using INNER JOIN. The attendee_id connects bookings with users, while event_id connects bookings with events.

Both confirmed and cancelled bookings are included. The results are sorted by booking ID in ascending order.

---

### Query 2: Show Events with no booking history, using "NOT EXISTS"

**Requirement:**

Find events that have never received a booking.

**Explanation:**

The NOT EXISTS clause checks whether an event has any matching records in the bookings table.

Only events with no booking history are returned. Events with cancelled bookings are not included because they still have booking records.

The results are sorted by event ID in ascending order.

---

### Query 3: Show available tech events that have at least one available seat, using "Where" clause.

**Requirement:**

Find tech events with at least one available seat that start on or after February 1, 2027, at 9:00 AM Dhaka time.

**Explanation:**

The WHERE clause filters events using three conditions connected by AND: the category must be tech, available seats must be greater than zero, and the event date must be on or after the specified cutoff.

The results are sorted by event date and then event ID in ascending order.

---

### Query 4:  Show ticket sales and revenue, using "GROUP BY" and "HAVING"

**Requirement:**

Find events with more than two confirmed bookings and display their confirmed booking count, total tickets sold, and revenue.

**Explanation:**

The WHERE clause excludes cancelled bookings before grouping.

GROUP BY groups the bookings by event ID, keeping events with the same title separate.

COUNT calculates the number of confirmed bookings, while SUM calculates the total tickets sold and revenue.

HAVING filters events with more than two confirmed bookings.

The results are sorted by revenue in descending order, followed by event ID in ascending order when revenues are equal.

---

## Key Features

- Three related database tables with primary and foreign keys
- SERIAL primary keys
- One-to-many and many-to-many relationships
- Data validation using SQL constraints
- Historical booking totals
- Booking history, ticket sales, and revenue reports
- Use of INNER JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM
- Official sample dataset containing 5 users, 7 events, and 15 bookings

---

## Viva Video

[EventHive Viva Video](https://drive.google.com/drive/folders/1BHZAkHryzbKDrh6vjs3ycDleZKBTsuhG?usp=sharing)

---

## Conclusion

EventHive demonstrates how an event booking system can be designed using relational database concepts and queried using PostgreSQL to retrieve booking history, available events, ticket sales, and revenue.
