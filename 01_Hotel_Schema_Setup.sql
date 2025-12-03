-- HOTEL TABLE CREATION
CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT
);

CREATE TABLE items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT,
    item_rate REAL
);

CREATE TABLE booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL
);

-- SAMPLE DATA
INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'New York'),
('21wrcxuy-88abcs', 'Mary Smith', '98XXXXXXXX', 'mary@example.com', 'California'),
('21wrcxuy-55lmno', 'Rahul Kumar', '99XXXXXXXX', 'rahul@example.com', 'Delhi');

INSERT INTO bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-77aa3-12abc', '2021-11-12 09:15:44', 'rm-sdf9-wer12', '21wrcxuy-88abcs'),
('bk-663xy-33ppq', '2021-11-20 11:22:10', 'rm-998fd-00plk', '21wrcxuy-55lmno'),
('bk-q034-q4o89', '2021-10-05 15:11:23', 'rm-1234-tyu87', '21wrcxuy-67erfn');

INSERT INTO items VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-bb78l-poi87', 'Paneer Butter Masala', 150),
('itm-cc90j-lk987', 'Jeera Rice', 60);

INSERT INTO booking_commercials VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4', 'bk-q034-q4o89', 'bl-34qhd-r7h8', '2021-10-23 12:05:37', 'itm-a07vh-aer8', 2),
('88xx-poi33-klo9',  'bk-q034-q4o89', 'bl-34qhd-r7h8', 'itm-bb78l-poi87', 0.5),
('723ab-pp908-nm77', 'bk-77aa3-12abc', 'bl-9987q-wq123', '2021-11-12 13:33:30', 'itm-a9e8-q8fu', 4),
('441cd-ll321-bb76', 'bk-77aa3-12abc', 'bl-9987q-wq123', 'itm-cc90j-lk987', 1),
('993xy-ff561-po90', 'bk-663xy-33ppq', 'bl-55pp2-zz115', '2021-11-20 10:17:51', 'itm-a07vh-aer8', 3);
