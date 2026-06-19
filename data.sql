CREATE DATABASE startersql;
USE startersql;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    dob DATE,
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (name, gender, email, dob, salary) VALUES
('Utag', 'Male', 'utag8925@gmail.com', '2005-09-08', 60000.00),
('Aditya', 'Male', 'aditya01@gmail.com', '2000-05-12', 52000.00),
('Harshit', 'Male', 'harshit02@gmail.com', '2000-01-06', 48000.00),
('Kashish', 'Female', 'kashish03@gmail.com', '2001-02-01', 45000.00),
('Vanshika', 'Female', 'vanshika04@gmail.com', '2002-07-04', 47000.00),
('Satyam', 'Male', 'satyam05@gmail.com', '1998-07-24', 55000.00),
('Vivek', 'Male', 'vivek06@gmail.com', '2000-12-07', 60000.00),
('Priya', 'Female', 'priya07@gmail.com', '1997-03-15', 65000.00),
('Rohan', 'Male', 'rohan08@gmail.com', '1996-09-10', 70000.00),
('Sneha', 'Female', 'sneha09@gmail.com', '2002-01-05', 48000.00),
('Amit', 'Male', 'amit10@gmail.com', '1995-06-30', 75000.00),
('Neha', 'Female', 'neha11@gmail.com', '1998-08-25', 54000.00),
('Rahul', 'Male', 'rahul12@gmail.com', '1997-04-18', 62000.00),
('Ananya', 'Female', 'ananya13@gmail.com', '2001-10-05', 46000.00),
('Arjun', 'Male', 'arjun14@gmail.com', '1996-12-12', 72000.00),
('Divya', 'Female', 'divya15@gmail.com', '1999-03-22', 50000.00),
('Karan', 'Male', 'karan16@gmail.com', '1995-11-11', 80000.00),
('Meera', 'Female', 'meera17@gmail.com', '1997-07-07', 56000.00),
('Sahil', 'Male', 'sahil18@gmail.com', '1998-09-09', 61000.00),
('Pooja', 'Female', 'pooja19@gmail.com', '2000-01-01', 47000.00),
('Varun', 'Male', 'varun20@gmail.com', '1996-05-05', 69000.00),
('Shreya', 'Female', 'shreya21@gmail.com', '1999-02-14', 53000.00),
('Manish', 'Male', 'manish22@gmail.com', '1997-08-08', 64000.00),
('Ritika', 'Female', 'ritika23@gmail.com', '2001-06-06', 48000.00),
('Deepak', 'Male', 'deepak24@gmail.com', '1995-09-19', 77000.00),
('Simran', 'Female', 'simran25@gmail.com', '1998-04-04', 52000.00),
('Nikhil', 'Male', 'nikhil26@gmail.com', '1996-02-02', 71000.00),
('Aishwarya', 'Female', 'aishwarya27@gmail.com', '1999-12-12', 49000.00),
('Rajeev', 'Male', 'rajeev28@gmail.com', '1997-07-21', 63000.00),
('Tanvi', 'Female', 'tanvi29@gmail.com', '2000-08-08', 51000.00),
('Abhishek', 'Male', 'abhishek30@gmail.com', '1995-03-03', 78000.00),
('Nisha', 'Female', 'nisha31@gmail.com', '1998-05-15', 54000.00),
('Rajat', 'Male', 'rajat32@gmail.com', '1996-10-10', 69000.00),
('Swati', 'Female', 'swati33@gmail.com', '1999-09-09', 50000.00),
('Ankit', 'Male', 'ankit34@gmail.com', '1997-11-30', 65000.00),
('Pallavi', 'Female', 'pallavi35@gmail.com', '2001-01-25', 47000.00),
('Ramesh', 'Male', 'ramesh36@gmail.com', '1995-06-06', 80000.00),
('Snehal', 'Female', 'snehal37@gmail.com', '1998-02-02', 52000.00),
('Ajay', 'Male', 'ajay38@gmail.com', '1996-12-01', 72000.00),
('Bhavna', 'Female', 'bhavna39@gmail.com', '1999-04-04', 49000.00),
('Gaurav', 'Male', 'gaurav40@gmail.com', '2000-03-05', 66000.00),
('Radhika', 'Female', 'radhika41@gmail.com', '2000-10-10', 51000.00),
('Sandeep', 'Male', 'sandeep42@gmail.com', '1995-05-05', 78000.00),
('Anjali', 'Female', 'anjali43@gmail.com', '1998-08-08', 54000.00),
('Ashish', 'Male', 'ashish44@gmail.com', '1996-09-09', 70000.00),
('Komal', 'Female', 'komal45@gmail.com', '1999-12-12', 50000.00),
('Vikas', 'Male', 'vikas46@gmail.com', '2000-01-05', 67000.00),
('Shalini', 'Female', 'shalini47@gmail.com', '2001-06-06', 48000.00),
('Ravi', 'Male', 'ravi48@gmail.com', '1995-11-11', 82000.00),
('Preeti', 'Female', 'preeti49@gmail.com', '1998-07-07', 53000.00),
('Mohit', 'Male', 'mohit50@gmail.com', '1996-01-01', 75000.00);

SELECT * FROM users;

UPDATE users 
	SET dob=null WHERE id IN (3,15,26,34,48);
