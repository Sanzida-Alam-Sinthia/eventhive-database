-- EventHive Event Booking System
-- Database: PostgreSQL
-- Tables used: users, events, bookings


-- Query 1. Booking History
-- Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. 
-- Include cancelled bookings and order by booking ID from lowest to highest.

select
    bookings.id as booking_id,
    users.name as attendee_name,
    events.id as event_id,
    events.title as event_title,
    bookings.tickets_booked,
    bookings.total_price,
    bookings.status
from bookings
inner join users on bookings.attendee_id = users.id
inner join events on bookings.event_id = events.id
order by bookings.id asc;


-- Query 2 . Events with no booking history 
-- Find events that have never received a booking.
-- An event with only cancelled bookings still has booking history.

select
    events.id as event_id,
    events.title,
    events.category
from events
where not exists (
    select *
    from bookings
    where bookings.event_id = events.id
)
order by events.id asc;

-- Query 3
-- Find tech events with available seats starting on or after
-- February 1, 2027, at 9:00 AM Dhaka time.
-- Sort by event date, then event ID.

select
    id as event_id,
    title,
    available_seats,
    price
from events
where category = 'tech'
    and available_seats > 0
    and date >= '2027-02-01 09:00:00+06'
order by date asc, id asc;


-- Query 4
-- Find events with more than two confirmed bookings.
-- Calculate confirmed bookings, tickets sold, and revenue.
-- Group by event ID and title to keep different events separate.

select
    event_id,
    title,
    count(*) confirmed_bookings,
    sum(tickets_booked) tickets_sold,
    sum(total_price) revenue
from bookings
inner join events on bookings.event_id = events.id
where status = 'confirmed'
group by event_id, title
having count(*) > 2
order by revenue desc, event_id asc;
