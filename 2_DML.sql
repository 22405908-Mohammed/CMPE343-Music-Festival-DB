-- Music Festival & Concert Management System
-- Part 2: Insert, Update, Delete & Display Data (DML)

-- Insert venues
INSERT INTO Venue VALUES
(1, 'Kyrenia Amphitheatre',   'Harbour Road 12',   'Kyrenia',   'Cyprus', 3500),
(2, 'Nicosia Culture Park',   'Ataturk Avenue 45', 'Nicosia',   'Cyprus', 8000),
(3, 'Famagusta Open Stage',   'Salamis Road 3',    'Famagusta', 'Cyprus', 5000),
(4, 'Karpaz Beach Arena',     'Golden Beach',      'Karpaz',    'Cyprus', 2000),
(5, 'Bellapais Abbey Garden', 'Bellapais Village', 'Kyrenia',   'Cyprus', 1200);

-- Insert festivals
INSERT INTO Festival VALUES
(1, 'Summer Sound Fest',    'Music',     '2026-07-10', '2026-07-12', 'Three days of pop and rock music',       2),
(2, 'Jazz by the Sea',      'Jazz',      '2026-08-05', '2026-08-06', 'Evening jazz concerts near the harbour', 1),
(3, 'Spring Food Festival', 'Food',      '2026-04-18', '2026-04-20', 'Local food and street cooking',          3),
(4, 'Bellapais Music Week', 'Classical', '2026-05-25', '2026-05-31', 'Classical music in the abbey garden',    5),
(5, 'Winter Lights Fest',   'Culture',   '2026-12-20', '2026-12-22', 'Light shows and local art',              2),
(6, 'Rock the Coast',       'Music',     '2027-06-15', '2027-06-17', 'Rock bands on the beach',                4);

-- Insert artists
INSERT INTO Artist VALUES
(1,  'Adele',        'Pop',       'UK',       'adele@music.com'),
(2,  'The Weeknd',   'Pop',       'Canada',   'weeknd@music.com'),
(3,  'Drake',        'Hip Hop',   'Canada',   'drake@music.com'),
(4,  'Taylor Swift', 'Pop',       'USA',      'taylor@music.com'),
(5,  'Ed Sheeran',   'Pop',       'UK',       'edsheeran@music.com'),
(6,  'Burna Boy',    'Afrobeats', 'Nigeria',  'burnaboy@music.com'),
(7,  'Shakira',      'Latin Pop', 'Colombia', 'shakira@music.com'),
(8,  'Coldplay',     'Rock',      'UK',       'coldplay@music.com'),
(9,  'Bruno Mars',   'Pop',       'USA',      'brunomars@music.com'),
(10, 'Rihanna',      'R&B',       'Barbados', 'rihanna@music.com');

-- Insert performances
INSERT INTO Performance VALUES
(1,  1, 1,  'Main Stage', '2026-07-10', '19:00:00', '20:30:00'),
(2,  1, 2,  'Stage A',    '2026-07-10', '20:45:00', '22:00:00'),
(3,  1, 8,  'Main Stage', '2026-07-11', '21:00:00', '22:45:00'),
(4,  2, 4,  'Harbour B',  '2026-08-05', '18:00:00', '19:30:00'),
(5,  2, 5,  'Main Stage', '2026-08-06', '19:00:00', '20:30:00'),
(6,  5, 6,  'Stage A',    '2026-12-20', '20:00:00', '21:30:00'),
(7,  5, 7,  'Stage B',    '2026-12-21', '18:00:00', '19:30:00'),
(8,  5, 3,  'Main Stage', '2026-12-21', '20:00:00', '21:30:00'),
(9,  5, 9,  'Stage A',    '2026-12-22', '20:00:00', '21:30:00'),
(10, 5, 10, 'Main Stage', '2026-12-22', '21:45:00', '23:15:00');

-- Insert customers
INSERT INTO Customer VALUES
(1,  'Ahmad',  'Ali',      'ahmad@gmail.com',  '0790000001', 'Amman'),
(2,  'Sara',   'Mohammed', 'sara@gmail.com',   '0530000002', 'Istanbul'),
(3,  'Omar',   'Hassan',   'omar@gmail.com',   '0790000003', 'Amman'),
(4,  'Lina',   'Khaled',   'lina@gmail.com',   '0310000004', 'Beirut'),
(5,  'Adam',   'Smith',    'adam@gmail.com',   '0960000005', 'Nicosia'),
(6,  'Maya',   'Ibrahim',  'maya@gmail.com',   '0500000006', 'Dubai'),
(7,  'Yousef', 'Khalil',   'yousef@gmail.com', '0790000007', 'Amman'),
(8,  'Nour',   'Ahmad',    'nour@gmail.com',   '0530000008', 'Ankara'),
(9,  'Daniel', 'Brown',    'daniel@gmail.com', '0960000009', 'Kyrenia'),
(10, 'Layla',  'Omar',     'layla@gmail.com',  '0500000010', 'Abu Dhabi');

-- Insert bookings
INSERT INTO Booking VALUES
(1,  1,  1, '2026-12-01', 1, 150.00, 'Confirmed'),
(2,  1,  5, '2026-12-02', 1,  75.00, 'Confirmed'),
(3,  2,  1, '2026-12-03', 1,  40.00, 'Confirmed'),
(4,  2,  2, '2026-12-04', 1, 150.00, 'Pending'),
(5,  3,  1, '2026-12-05', 1,  75.00, 'Confirmed'),
(6,  4,  2, '2026-12-06', 1,  40.00, 'Confirmed'),
(7,  5,  5, '2026-12-07', 1, 150.00, 'Pending'),
(8,  6,  3, '2026-12-08', 1,  75.00, 'Confirmed'),
(9,  7,  4, '2026-12-09', 1,  40.00, 'Confirmed'),
(10, 8,  5, '2026-12-10', 1, 150.00, 'Cancelled'),
(11, 9,  1, '2026-12-11', 1,  75.00, 'Confirmed'),
(12, 10, 5, '2026-12-12', 1,  40.00, 'Confirmed'),
(13, 3,  5, '2026-12-13', 1, 150.00, 'Pending'),
(14, 5,  1, '2026-12-14', 1,  75.00, 'Confirmed'),
(15, 1,  2, '2026-12-15', 1,  40.00, 'Confirmed');

-- Insert tickets
INSERT INTO Ticket VALUES
(1,  1,  'VIP',     150.00, 'A-01', 'TKT-2026-001', '2026-12-01'),
(2,  2,  'Regular',  75.00, 'B-10', 'TKT-2026-002', '2026-12-02'),
(3,  3,  'Student',  40.00, 'C-15', 'TKT-2026-003', '2026-12-03'),
(4,  4,  'VIP',     150.00, 'A-02', 'TKT-2026-004', '2026-12-04'),
(5,  5,  'Regular',  75.00, 'B-11', 'TKT-2026-005', '2026-12-05'),
(6,  6,  'Student',  40.00, 'C-16', 'TKT-2026-006', '2026-12-06'),
(7,  7,  'VIP',     150.00, 'A-03', 'TKT-2026-007', '2026-12-07'),
(8,  8,  'Regular',  75.00, 'B-12', 'TKT-2026-008', '2026-12-08'),
(9,  9,  'Student',  40.00, 'C-17', 'TKT-2026-009', '2026-12-09'),
(10, 10, 'VIP',     150.00, 'A-04', 'TKT-2026-010', '2026-12-10'),
(11, 11, 'Regular',  75.00, 'B-13', 'TKT-2026-011', '2026-12-11'),
(12, 12, 'Student',  40.00, 'C-18', 'TKT-2026-012', '2026-12-12'),
(13, 13, 'VIP',     150.00, 'A-05', 'TKT-2026-013', '2026-12-13'),
(14, 14, 'Regular',  75.00, 'B-14', 'TKT-2026-014', '2026-12-14'),
(15, 15, 'Student',  40.00, 'C-19', 'TKT-2026-015', '2026-12-15');

-- Insert payments
INSERT INTO Payment VALUES
(1,  1,  150.00, '2026-12-01', 'Card',          'Completed'),
(2,  2,   75.00, '2026-12-02', 'Cash',          'Completed'),
(3,  3,   40.00, '2026-12-03', 'Bank Transfer', 'Completed'),
(4,  4,  150.00, '2026-12-04', 'Card',          'Completed'),
(5,  5,   75.00, '2026-12-05', 'Cash',          'Completed'),
(6,  6,   40.00, '2026-12-06', 'Bank Transfer', 'Completed'),
(7,  7,  150.00, '2026-12-07', 'Card',          'Completed'),
(8,  8,   75.00, '2026-12-08', 'Cash',          'Completed'),
(9,  9,   40.00, '2026-12-09', 'Bank Transfer', 'Completed'),
(10, 10, 150.00, '2026-12-10', 'Card',          'Completed'),
(11, 11,  75.00, '2026-12-11', 'Cash',          'Completed'),
(12, 12,  40.00, '2026-12-12', 'Bank Transfer', 'Completed'),
(13, 13, 150.00, '2026-12-13', 'Card',          'Pending');

-- Insert a new customer
INSERT INTO Customer VALUES (11, 'Test', 'Customer', 'test@example.com', '0999999999', 'Nicosia');

-- Update customer phone number
UPDATE Customer
SET phone = '0791111111'
WHERE customer_id = 1;

SELECT * FROM Customer WHERE customer_id = 1;

-- Delete the test customer
DELETE FROM Customer
WHERE customer_id = 11;

SELECT * FROM Customer WHERE customer_id = 11;

-- Show all table records
SELECT * FROM Venue;
SELECT * FROM Festival;
SELECT * FROM Artist;
SELECT * FROM Performance;
SELECT * FROM Customer;
SELECT * FROM Booking;
SELECT * FROM Ticket;
SELECT * FROM Payment;
