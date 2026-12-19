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
