-- Music Festival & Concert Management System
-- Part 3: SQL Queries (18 Queries)

-- Query 1: List all festivals
SELECT festival_id, festival_name, genre, start_date, end_date
FROM Festival
ORDER BY start_date;

-- Query 2: List all venues
SELECT venue_id, venue_name, address, city, country, capacity
FROM Venue
ORDER BY venue_id;

-- Query 3: Show festivals with venue details and duration
SELECT Festival.festival_name,
       Festival.genre,
       YEAR(Festival.start_date) AS festival_year,
       Festival.start_date,
       Festival.end_date,
       Venue.venue_name,
       Venue.city,
       Venue.capacity,
       DATEDIFF(Festival.end_date, Festival.start_date) + 1 AS duration_days
FROM Festival
INNER JOIN Venue ON Festival.venue_id = Venue.venue_id
ORDER BY Festival.start_date;

-- Query 4: List all artists
SELECT artist_id, artist_name, genre, country, email
FROM Artist
ORDER BY artist_id;

-- Query 5: Filter artists by Pop genre
SELECT artist_id, artist_name, genre, country
FROM Artist
WHERE genre = 'Pop'
ORDER BY artist_name;

-- Query 6: Show artist performance schedules
SELECT Artist.artist_name,
       Artist.genre,
       Festival.festival_name,
       Performance.stage_name,
       Performance.perf_date,
       Performance.start_time,
       Performance.end_time
FROM Artist
INNER JOIN Performance ON Artist.artist_id = Performance.artist_id
INNER JOIN Festival ON Performance.festival_id = Festival.festival_id
ORDER BY Performance.perf_date, Performance.start_time;

-- Query 7: List all customers
SELECT customer_id, first_name, last_name, email, phone, city
FROM Customer
ORDER BY customer_id;

-- Query 8: Show customer bookings
SELECT Customer.customer_id,
       Customer.first_name,
       Customer.last_name,
       Festival.festival_name,
       Booking.booking_id,
       Booking.booking_date,
       Booking.booking_status
FROM Customer
INNER JOIN Booking ON Customer.customer_id = Booking.customer_id
INNER JOIN Festival ON Booking.festival_id = Festival.festival_id
ORDER BY Booking.booking_id;

-- Query 9: Find customers with more than one booking
SELECT Customer.customer_id,
       Customer.first_name,
       Customer.last_name,
       COUNT(Booking.booking_id) AS total_bookings
FROM Customer
INNER JOIN Booking ON Customer.customer_id = Booking.customer_id
GROUP BY Customer.customer_id, Customer.first_name, Customer.last_name
HAVING COUNT(Booking.booking_id) > 1
ORDER BY total_bookings DESC;

-- Query 10: List all tickets with booking info
SELECT Ticket.ticket_id,
       Ticket.ticket_code,
       Ticket.booking_id,
       Booking.booking_date,
       Booking.booking_status,
       Ticket.ticket_type,
       Ticket.price,
       Ticket.seat_no,
       Ticket.issued_date
FROM Ticket
INNER JOIN Booking ON Booking.booking_id = Ticket.booking_id
ORDER BY Ticket.ticket_id;

-- Query 11: Total tickets and sales by ticket type
SELECT ticket_type,
       COUNT(*) AS tickets_issued,
       SUM(price) AS ticket_value
FROM Ticket
GROUP BY ticket_type
ORDER BY ticket_type;

-- Query 12: Total revenue from completed payments
SELECT payment_method,
       COUNT(*) AS completed_payments,
       SUM(amount) AS payment_revenue
FROM Payment
WHERE payment_status = 'Completed'
GROUP BY payment_method
ORDER BY payment_method;

-- Query 13: Average ticket price
SELECT ROUND(AVG(price), 2) AS average_ticket_price
FROM Ticket;

-- Query 14: Highest and lowest ticket price
SELECT MAX(price) AS highest_ticket_price,
       MIN(price) AS lowest_ticket_price
FROM Ticket;

-- Query 15: Bookings made in the first week of December 2026
SELECT booking_id,
       customer_id,
       festival_id,
       booking_date,
       DAYNAME(booking_date) AS booking_day_name,
       total_amount,
       booking_status
FROM Booking
WHERE MONTH(booking_date) = 12
  AND booking_date BETWEEN '2026-12-01' AND '2026-12-07'
ORDER BY booking_date;

-- Query 16: Format customer names and emails
SELECT customer_id,
       UPPER(CONCAT(first_name, ' ', last_name)) AS full_name_upper,
       LOWER(email) AS normalized_email
FROM Customer
ORDER BY customer_id;

-- Query 17: Artists performing in Nicosia
SELECT artist_name, genre, country
FROM Artist
WHERE artist_id IN (
    SELECT Performance.artist_id
    FROM Performance
    INNER JOIN Festival ON Performance.festival_id = Festival.festival_id
    INNER JOIN Venue ON Festival.venue_id = Venue.venue_id
    WHERE Venue.city = 'Nicosia'
);

-- Query 18: Total tickets sold per festival
SELECT Festival.festival_name,
       COUNT(Ticket.ticket_id) AS tickets_sold,
       SUM(Ticket.price) AS total_ticket_sales
FROM Festival
LEFT JOIN Booking ON Festival.festival_id = Booking.festival_id
LEFT JOIN Ticket ON Booking.booking_id = Ticket.booking_id
GROUP BY Festival.festival_id, Festival.festival_name
ORDER BY tickets_sold DESC;
