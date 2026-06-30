DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Matches;
DROP TABLE IF EXISTS Users;

-- Users

CREATE TABLE Users (
user_id INT PRIMARY KEY,
full_name VARCHAR(200) NOT NULL,
email VARCHAR(200) UNIQUE NOT NULL,
role VARCHAR(50) NOT NULL,
phone_number VARCHAR(50),
    CHECK (
    role IN ('Football Fan', 'Ticket Manager')
          )
);

-- Matches

CREATE TABLE Matches (
match_id INT PRIMARY KEY,
fixture VARCHAR(255) NOT NULL,
tournament_category VARCHAR(200) NOT NULL,
base_ticket_price DECIMAL(10,2) NOT NULL,
match_status VARCHAR(50) NOT NULL,
CHECK (base_ticket_price >= 0),
CHECK (
       match_status IN (
            'Available',
            'Selling Fast',
            'Sold Out',
            'Postponed'
        )
    )
);

-- Bookings

CREATE TABLE Bookings (
booking_id INT PRIMARY KEY,
user_id INT NOT NULL,
match_id INT NOT NULL,
seat_number VARCHAR(20),
payment_status VARCHAR(20),
total_cost DECIMAL(10,2) NOT NULL,

FOREIGN KEY (user_id) REFERENCES Users(user_id),

FOREIGN KEY (match_id) REFERENCES Matches(match_id),

CHECK (total_cost >= 0),

CHECK (
        payment_status IN (
            'Pending',
            'Confirmed',
            'Cancelled',
            'Refunded'
        )
        OR payment_status IS NULL
    )
);
