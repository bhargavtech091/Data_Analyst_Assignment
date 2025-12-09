-- 01_Hotel_Schema_Setup.sql
-- Simple schema for Hotel example
CREATE TABLE users (
  user_id TEXT PRIMARY KEY,
  name TEXT,
  phone_number TEXT,
  mail_id TEXT,
  billing_address TEXT
);

CREATE TABLE bookings (
  booking_id TEXT PRIMARY KEY,
  booking_date TIMESTAMP,
  room_no TEXT,
  user_id TEXT REFERENCES users(user_id)
);

CREATE TABLE items (
  item_id TEXT PRIMARY KEY,
  item_name TEXT,
  item_rate NUMERIC
);

CREATE TABLE booking_commercials (
  id TEXT PRIMARY KEY,
  booking_id TEXT REFERENCES bookings(booking_id),
  bill_id TEXT,
  bill_date TIMESTAMP,
  item_id TEXT REFERENCES items(item_id),
  item_quantity NUMERIC
);
