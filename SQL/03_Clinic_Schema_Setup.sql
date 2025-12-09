-- 03_Clinic_Schema_Setup.sql
CREATE TABLE clinics (
  cid TEXT PRIMARY KEY,
  clinic_name TEXT,
  city TEXT,
  state TEXT,
  country TEXT
);

CREATE TABLE customer (
  uid TEXT PRIMARY KEY,
  name TEXT,
  mobile TEXT
);

CREATE TABLE clinic_sales (
  oid TEXT PRIMARY KEY,
  uid TEXT REFERENCES customer(uid),
  cid TEXT REFERENCES clinics(cid),
  amount NUMERIC,
  datetime TIMESTAMP,
  sales_channel TEXT
);

CREATE TABLE expenses (
  eid TEXT PRIMARY KEY,
  cid TEXT REFERENCES clinics(cid),
  description TEXT,
  amount NUMERIC,
  datetime TIMESTAMP
);
