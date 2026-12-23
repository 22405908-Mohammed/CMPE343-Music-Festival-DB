# CMPE343 — Music Festival & Concert Management System

A relational database project built for **CMPE343 (Database Management Systems)**. The system manages venues, festivals, artists, performance schedules, customers, bookings, tickets, and payments using **MySQL 9.7.4** hosted on **Railway** and managed via **HeidiSQL**.

* **Repository:** <https://github.com/22405908-Mohammed/CMPE343-Music-Festival-DB>
* **Database Name:** `railway` (8 normalized tables, 51 columns, 288.0 KiB)
* **Date:** December 2026

---

## Team Members & Contributions

| Name | Student ID | Assigned Tables / Role | Queries |
| :--- | :---: | :--- | :---: |
| **Khalid Elbltagy** | 22305791 | `Festival`, `Venue`, Schema Review & ER Diagram | Q1–Q3 |
| **Musab Elfaki** | 22319681 | `Artist`, `Performance` | Q4–Q6 |
| **Kamel Shaat** | 22209186 | `Customer`, `Booking` & DML (`INSERT`/`UPDATE`/`DELETE`) | Q7–Q9 |
| **Ahmed Ghanam** | 22306935 | `Ticket`, `Payment` | Q10–Q12 |
| **Mohammed Al Otafi** | 22405908 | Integration, Railway/HeidiSQL Setup, GitHub, Screenshots, PowerPoint & Final Report | Q13–Q18 |

---

## Database Schema Overview

The schema consists of **8 normalized tables** with `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT`, and `CHECK` constraints (0 warnings on execution).

| Table | Primary Key | Foreign Keys | Rows | Key Constraints |
| :--- | :--- | :--- | :---: | :--- |
| `Venue` | `venue_id` | — | 5 | `country DEFAULT 'Cyprus'`, `CHECK (capacity > 0)` |
| `Festival` | `festival_id` | `venue_id` → `Venue` | 6 | `genre DEFAULT 'Music'`, `CHECK (end_date >= start_date)` |
| `Artist` | `artist_id` | — | 10 | `email UNIQUE` |
| `Performance` | `performance_id` | `festival_id`, `artist_id` | 10 | `CHECK (end_time > start_time)` |
| `Customer` | `customer_id` | — | 10 | `email UNIQUE` |
| `Booking` | `booking_id` | `customer_id`, `festival_id` | 15 | `DEFAULT num_tickets=1, status='Confirmed'` |
| `Ticket` | `ticket_id` | `booking_id` → `Booking` | 15 | `ticket_code UNIQUE`, `CHECK (price >= 0)` |
| `Payment` | `payment_id` | `booking_id` → `Booking` | 13 | `booking_id UNIQUE` (1:1), `DEFAULT 'Pending'` |

### Relationships

* **Venue (1) → Festival (N):** `hosts`
* **Festival (1) → Performance (N):** `includes`
* **Artist (1) → Performance (N):** `performed_by`
* **Customer (1) → Booking (N):** `makes`
* **Festival (1) → Booking (N):** `for`
* **Booking (1) → Ticket (N):** `contains`
* **Booking (1) → Payment (1):** `paid_by`

---

## Repository Contents

| File / Folder | Description |
| :--- | :--- |
| `1_DDL.sql` | Table creation script with all 8 tables and integrity constraints |
| `2_DML.sql` | Sample data insertion, `INSERT`/`UPDATE`/`DELETE` test cycle on `Customer`, and `SELECT *` verification |
| `3_Queries.sql` | 18 analytical SQL queries (`JOIN`, `GROUP BY`, `HAVING`, subqueries, date/string functions, `LEFT JOIN`) |
| `ER_Diagram.png` | Entity-Relationship diagram for all 8 entities and cardinalities |
| `CMPE343_Final_Report.pdf` | Complete 19-page project report with all embedded screenshots and results |
| `screenshots/` | 29 HeidiSQL screenshots (`DDL_01`, `DML_01–DML_10`, `Q01–Q18`) |

---

## SQL Queries Summary (Q1–Q18)

| \# | Description | \# | Description |
| :---: | :--- | :---: | :--- |
| **Q1** | List all festivals ordered by start date | **Q10** | List all tickets with booking info |
| **Q2** | List all venues | **Q11** | Total tickets and sales by ticket type |
| **Q3** | Festivals with venue details & duration | **Q12** | Total revenue from completed payments |
| **Q4** | List all artists | **Q13** | Average ticket price (`88.33`) |
| **Q5** | Filter artists by Pop genre | **Q14** | Highest (`150.0`) and lowest (`40.0`) ticket price |
| **Q6** | Artist performance schedules | **Q15** | Bookings in the first week of Dec 2026 |
| **Q7** | List all customers | **Q16** | Format customer names (UPPER) & emails (lower) |
| **Q8** | Show customer bookings | **Q17** | Artists performing in Nicosia (subquery) |
| **Q9** | Customers with more than one booking | **Q18** | Total tickets sold per festival (`LEFT JOIN`) |

---

## Key Results

* **Total Venue Capacity:** 19,700 seats across 5 venues in Cyprus
* **Total Issued Tickets:** 15 tickets (Total value: `1,325.00`)
* **Completed Payment Revenue:** `1,060.00` (12 completed payments)
* **Average / Highest / Lowest Ticket Price:** `88.33` / `150.0` / `40.0`
* **Repeat Customers (>1 booking):** 4 customers (Ahmad Ali: 3; Sara, Omar, Adam: 2 each)
* **Top Festival by Ticket Sales Value:** Winter Lights Fest (`565.0`)

---

## How to Run

1. Connect to your **MySQL 9.x** server using **HeidiSQL** (or MySQL Workbench).
2. Create or select a database (e.g., `railway`).
3. Execute **`1_DDL.sql`** to create all 8 tables and constraints.
4. Execute **`2_DML.sql`** to populate sample data and test DML operations.
5. Execute **`3_Queries.sql`** to run all 18 analytical queries and view results.
