CREATE TABLE user2 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    dob DATE,
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user3 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    dob DATE,
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO user2 (name, gender, email, dob, salary) VALUES
('Aarav', 'Male', 'aarav01@gmail.com', '2001-04-12', 50000.00),
('Diya', 'Female', 'diya02@gmail.com', '1999-07-25', 54000.00),
('Kunal', 'Male', 'kunal03@gmail.com', '1998-11-05', 60000.00),
('Riya', 'Female', 'riya04@gmail.com', '2000-06-30', 47000.00),
('Arnav', 'Male', 'arnav05@gmail.com', '1997-02-14', 72000.00),
('Rajat', 'Male', 'rajat09@gmail.com', '1999-01-10', 61000.00),
('Snehal', 'Female', 'snehal10@gmail.com', '2002-05-05', 46000.00),
('Saurabh', 'Male', 'saurabh09@gmail.com', '1996-06-06', 77000.00),
('Charu', 'Female', 'charu10@gmail.com', '1998-03-03', 52000.00);

INSERT INTO user3 (name, gender, email, dob, salary) VALUES
('Aarav', 'Male', 'aarav01@gmail.com', '2001-04-12', 50000.00),
('Diya', 'Female', 'diya02@gmail.com', '1999-07-25', 54000.00),
('Kunal', 'Male', 'kunal03@gmail.com', '1998-11-05', 60000.00),
('Ishaan', 'Male', 'ishaan01@gmail.com', '1996-03-03', 70000.00),
('Pallavi', 'Female', 'pallavi02@gmail.com', '1995-07-07', 68000.00),
('Shruti', 'Female', 'shruti04@gmail.com', '1998-12-12', 50000.00),
('Bhavya', 'Female', 'bhavya08@gmail.com', '2001-01-25', 48000.00),
('Saurabh', 'Male', 'saurabh09@gmail.com', '1996-06-06', 77000.00),
('Charu', 'Female', 'charu10@gmail.com', '1998-03-03', 52000.00);

SELECT * FROM user2;
SELECT * FROM user3;

-- ALTER TABLE user2 ADD COLUMN ref_id INT;
-- UPDATE user2 SET ref_id=id-2 WHERE id>2;
-- UPDATE user2 SET ref_id = 9 WHERE id<=2;