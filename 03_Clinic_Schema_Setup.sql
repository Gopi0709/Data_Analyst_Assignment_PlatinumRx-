-- CLINIC SYSTEM TABLE CREATION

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
    uid TEXT,
    cid TEXT,
    amount REAL,
    datetime TEXT,
    sales_channel TEXT
);

CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT,
    description TEXT,
    amount REAL,
    datetime TEXT
);

-- SAMPLE DATA
INSERT INTO clinics VALUES
('cnc-0100001', 'XYZ Clinic', 'Hyderabad', 'Telangana', 'India'),
('cnc-0100002', 'ABC Health Center', 'Hyderabad', 'Telangana', 'India'),
('cnc-0100003', 'Prime Clinic', 'Mumbai', 'Maharashtra', 'India');

INSERT INTO customer VALUES
('bk-09f3e-95hj', 'John Doe', '97XXXXXXXX'),
('us-77xaa-7766', 'Mary John', '98XXXXXXXX'),
('us-55xyza-8899', 'Rohit Sharma', '99XXXXXXXX');

INSERT INTO clinic_sales VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodexo'),
('ord-00100-00111', 'us-77xaa-7766', 'cnc-0100001', 12000, '2021-09-23 14:22:10', 'cash'),
('ord-00100-00122', 'bk-09f3e-95hj', 'cnc-0100002', 8000, '2021-09-25 10:11:09', 'online'),
('ord-00100-00133', 'us-55xyza-8899', 'cnc-0100003', 15000, '2021-09-26 16:45:00', 'cash');

INSERT INTO expenses VALUES
('exp-0100-00100', 'cnc-0100001', 'First Aid Supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100001', 'Cleaning Supplies', 200, '2021-09-24 09:15:20'),
('exp-0100-00102', 'cnc-0100002', 'Medical Equipment', 500, '2021-09-25 11:33:19'),
('exp-0100-00103', 'cnc-0100003', 'Sanitization', 700, '2021-09-26 08:22:00');
