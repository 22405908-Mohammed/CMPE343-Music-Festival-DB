-- Music Festival & Concert Management System
-- Part 1: Create Tables (DDL)

CREATE TABLE Venue (
    venue_id    INT PRIMARY KEY,
    venue_name  VARCHAR(100) NOT NULL,
    address     VARCHAR(150),
    city        VARCHAR(50) NOT NULL,
    country     VARCHAR(50) NOT NULL DEFAULT 'Cyprus',
    capacity    INT NOT NULL CHECK (capacity > 0)
);

CREATE TABLE Festival (
    festival_id    INT PRIMARY KEY,
    festival_name  VARCHAR(100) NOT NULL,
    genre          VARCHAR(50) NOT NULL DEFAULT 'Music',
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    description    VARCHAR(255),
    venue_id       INT NOT NULL,
    CHECK (end_date >= start_date),
    FOREIGN KEY (venue_id) REFERENCES Venue(venue_id)
);

CREATE TABLE Artist (
    artist_id    INT PRIMARY KEY,
    artist_name  VARCHAR(100) NOT NULL,
    genre        VARCHAR(50) NOT NULL,
    country      VARCHAR(50) NOT NULL,
    email        VARCHAR(100) UNIQUE
);

CREATE TABLE Performance (
    performance_id  INT PRIMARY KEY,
    festival_id     INT NOT NULL,
    artist_id       INT NOT NULL,
    stage_name      VARCHAR(50) NOT NULL,
    perf_date       DATE NOT NULL,
    start_time      TIME NOT NULL,
    end_time        TIME NOT NULL,
    CHECK (end_time > start_time),
    FOREIGN KEY (festival_id) REFERENCES Festival(festival_id),
    FOREIGN KEY (artist_id) REFERENCES Artist(artist_id)
);

CREATE TABLE Customer (
    customer_id  INT PRIMARY KEY,
    first_name   VARCHAR(50) NOT NULL,
    last_name    VARCHAR(50) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    phone        VARCHAR(20),
    city         VARCHAR(50)
);

CREATE TABLE Booking (
    booking_id      INT PRIMARY KEY,
    customer_id     INT NOT NULL,
    festival_id     INT NOT NULL,
    booking_date    DATE NOT NULL,
    num_tickets     INT NOT NULL DEFAULT 1 CHECK (num_tickets > 0),
    total_amount    DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    booking_status  VARCHAR(20) NOT NULL DEFAULT 'Confirmed'
                    CHECK (booking_status IN ('Confirmed', 'Pending', 'Cancelled')),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (festival_id) REFERENCES Festival(festival_id)
);

CREATE TABLE Ticket (
    ticket_id    INT PRIMARY KEY,
    booking_id   INT NOT NULL,
    ticket_type  VARCHAR(20) NOT NULL CHECK (ticket_type IN ('VIP', 'Regular', 'Student')),
    price        DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    seat_no      VARCHAR(10),
    ticket_code  VARCHAR(30) NOT NULL UNIQUE,
    issued_date  DATE NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

CREATE TABLE Payment (
    payment_id      INT PRIMARY KEY,
    booking_id      INT NOT NULL UNIQUE,
    amount          DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_date    DATE NOT NULL,
    payment_method  VARCHAR(20) NOT NULL CHECK (payment_method IN ('Card', 'Cash', 'Bank Transfer')),
    payment_status  VARCHAR(20) NOT NULL DEFAULT 'Pending'
                    CHECK (payment_status IN ('Pending', 'Completed', 'Failed', 'Refunded')),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);
