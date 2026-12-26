# Bus Ticket Management Database

A MySQL/MariaDB database for a bus ticket service. It covers routes, buses, schedules, seats, bookings, payments and customer feedback. This was a university group project for a database course.

## Database design

```mermaid
erDiagram
    ROUTE ||--o{ SCHEDULE : has
    BUS ||--o{ SCHEDULE : runs
    DRIVER ||--o{ SCHEDULE : drives
    BUS ||--o{ SEAT : has
    BUS ||--o{ STAFF : has
    BUS ||--o{ SERVICE : gets
    SCHEDULE ||--o{ BOOKING : has
    BOOKING ||--o{ TICKET : includes
    SEAT ||--o{ TICKET : assigned
    BOOKING ||--o{ PAYMENT : has
    USER ||--o{ USER_BOOKING : makes
    BOOKING ||--o{ USER_BOOKING : links
    USER ||--o{ FEEDBACK : writes
    ROUTE ||--o{ FEEDBACK : receives
```

## What is inside

- 13 tables linked with foreign keys
- 2 views: booked ticket details and average rating per route
- 1 stored procedure: `GetUserBookings`
- 1 trigger that refuses ratings outside 1 to 5

## My role

I wrote code, tested the project and fixed bugs.

## How to run

Start MySQL or MariaDB (XAMPP works), then import both files in this order:

```bash
mysql -u root -p < sql/schema.sql
mysql -u root -p < sql/sample_data.sql
```

`schema.sql` drops and recreates its tables, so do not run it on a `bus_ticket` database you want to keep.

Try these queries:

```sql
USE bus_ticket;
SELECT * FROM routefeedbacksummary;
SELECT * FROM bookedticketsdetails;
CALL GetUserBookings(1);
```

All people in the sample data are made up.

## Next steps

- Stop the same seat from being sold twice for one schedule
- Add a simple web interface