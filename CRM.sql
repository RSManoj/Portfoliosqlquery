-- Database Creation 
CREATE DATABASE crm;
-- Database Using
USE crm;

-- Table 1
CREATE TABLE customers (
c_id INT PRIMARY KEY,
c_name VARCHAR (50),
c_number INT UNIQUE,
c_mail VARCHAR (50) UNIQUE,
c_address TEXT
);

-- Table 2
CREATE TABLE employees (
e_id INT PRIMARY KEY,
e_name VARCHAR (50),
e_number INT UNIQUE,
e_mail VARCHAR (50) UNIQUE,
e_role TEXT
);

-- Table 3
CREATE TABLE products (
p_id INT PRIMARY KEY,
p_name VARCHAR (50),
p_value INT,
p_category VARCHAR (75),
p_description VARCHAR (100)
);

-- Table 4
CREATE TABLE campaign (
ca_id INT PRIMARY KEY,
ca_name VARCHAR (50),
ca_place VARCHAR (50),
ca_start DATE,
ca_end DATE
);

-- Table 5
CREATE TABLE leads (
l_id INT PRIMARY KEY,
c_id INT,
e_id INT,
l_created DATE,
l_status VARCHAR (50),
FOREIGN KEY (c_id) REFERENCES customers(c_id),
FOREIGN KEY (e_id) REFERENCES employees(e_id)
);

-- Table 6
CREATE TABLE salesoppournities (
so_id INT PRIMARY KEY,
l_id INT,
p_id INT,
p_value INT,
stage VARCHAR (50),
FOREIGN KEY (l_id) REFERENCES leads (l_id),
FOREIGN KEY (p_id) REFERENCES products (p_id)
);

-- Table 7
CREATE TABLE services (
s_id INT PRIMARY KEY,
c_id INT,
e_id INT,
s_status VARCHAR (50),
s_created DATE,
FOREIGN KEY (c_id) REFERENCES customers (c_id),
FOREIGN KEY (e_id) REFERENCES employees (e_id)
);

-- Table 1 Data Insertion
INSERT INTO customers (c_id, c_name, c_number, c_mail, c_address) VALUES
(1, 'Aditi Sharma', 987654, 'aditisharma@example.com', 'Delhi');

INSERT INTO customers (c_id, c_name, c_number, c_mail, c_address) VALUES
(2, 'Rahul Mehta', 912345, 'rahulmehta@example.com', 'Mumbai'),
(3, 'Sneha Reddy', 998877, 'snehareddy@example.com', 'Hyderabad'),
(4, 'Vikram Patel', 901234, 'vikrampatel@example.com', 'Ahmedabad'),
(5, 'Neha Kapoor', 978561, 'nehakapoor@example.com', 'Pune'),
(6, 'Aman Khan', 987120, 'amankhan@example.com', 'Lucknow'),
(7, 'Priya Verma', 989898, 'priyaverma@example.com', 'Chennai'),
(8, 'Rohit Jain', 965432, 'rohitjain@example.com', 'Jaipur'),
(9, 'Kiran Das', 912398, 'kirandas@example.com', 'Kolkata'),
(10, 'Divya Nair', 934567, 'divyanair@example.com', 'Bangalore'),
(11, 'Manoj Yadav', 900112, 'manojyadav@example.com', 'Patna'),
(12, 'Shruti Sen', 911223, 'shrutisen@example.com', 'Guwahati'),
(13, 'Alok Bansal', 987098, 'alokbansal@example.com', 'Nagpur'),
(14, 'Tanya Joshi', 909090, 'tanyajoshi@example.com', 'Dehradun'),
(15, 'Nikhil Rao', 988889, 'nikhilrao@example.com', 'Bhopal'),
(16, 'Meera Iyer', 976543, 'meeraiyer@example.com', 'Coimbatore'),
(17, 'Suresh Kumar', 999887, 'sureshkumar@example.com', 'Noida'),
(18, 'Pooja Desai', 944556, 'poojadesai@example.com', 'Surat'),
(19, 'Deepak Bhatt', 977766, 'deepakbhatt@example.com', 'Chandigarh'),
(20, 'Ishita Ghosh', 933221, 'ishitaghosh@example.com', 'Ranchi');
SELECT * FROM customers;

-- Table 2 Data Insertion
INSERT INTO Employees (e_id, e_name, e_number, e_mail, e_role) VALUES
(1, 'Ravi Kumar', 123456, 'ravikumar@examplecom', 'Sales Executive'),
(2, 'Priya Sharma', 234567, 'priyasharma@examplecom', 'Support Agent'),
(3, 'Amit Singh', 345678, 'amitsingh@examplecom', 'CRM Manager'),
(4, 'Nikita Mehta', 456789, 'nikitamehta@examplecom', 'Sales Lead'),
(5, 'Vikash Rao', 567890, 'vikashrao@examplecom', 'Support Engineer'),
(6, 'Kavya Verma', 678901, 'kavyaverma@examplecom', 'Marketing Head'),
(7, 'Anand Yadav', 789012, 'anandyadav@examplecom', 'HR Executive'),
(8, 'Sneha Iyer', 890123, 'snehaiyer@examplecom', 'Campaign Manager'),
(9, 'Naveen Bhat', 901234, 'naveenbhat@examplecom', 'Product Specialist'),
(10, 'Divya Rani', 112233, 'divyarani@examplecom', 'Sales Intern'),
(11, 'Rohit Das', 223344, 'rohitdas@examplecom', 'Customer Success'),
(12, 'Shruti Sen', 334455, 'shrutisen@examplecom', 'CRM Executive'),
(13, 'Tarun Nair', 445566, 'tarunnair@examplecom', 'Support Agent'),
(14, 'Meghna Joshi', 556677, 'meghnajoshi@examplecom', 'Lead Generator'),
(15, 'Harsh Modi', 667788, 'harshmodi@examplecom', 'Business Analyst'),
(16, 'Latha Rao', 778899, 'latharao@examplecom', 'Technical Lead'),
(17, 'Akhil Singh', 889900, 'akhilsingh@examplecom', 'Sales Associate'),
(18, 'Pooja Reddy', 990011, 'poojareddy@examplecom', 'Support Trainee'),
(19, 'Farhan Ali', 111222, 'farhanali@examplecom', 'Account Manager'),
(20, 'Pavithra Shetty', 222333, 'pavithrashetty@examplecom', 'Sales Lead');
SELECT * FROM employees;

-- Table 3 Data Insertion
INSERT INTO products (p_id, p_name, p_value, p_category, p_description) VALUES
(1, 'CRM Basic Plan', 1999, 'Software', 'Entry-level CRM features for small teams'),
(2, 'CRM Pro Plan', 4999, 'Software', 'Advanced features including automation'),
(3, 'Email Marketing Addon', 999, 'Addon', 'Bulk email campaigns and tracking'),
(4, 'Customer Chat Widget', 1499, 'Tool', 'Live chat integration for websites'),
(5, 'Leads Tracker', 1299, 'Addon', 'Helps track and manage incoming leads'),
(6, 'Sales Dashboard', 1599, 'Dashboard', 'Visual sales metrics and reports'),
(7, 'Support Ticket System', 1999, 'Module', 'Handles customer support tickets'),
(8, 'Mobile CRM App', 2999, 'App', 'CRM on-the-go for mobile devices'),
(9, 'Data Backup Service', 799, 'Service', 'Automated data backup weekly'),
(10, 'AI Lead Scoring', 2499, 'AI Tool', 'Ranks leads by probability of conversion'),
(11, 'Voice Call Integration', 2199, 'Communication', 'Call customers directly from CRM'),
(12, 'SMS Campaign Tool', 999, 'Communication', 'Send bulk SMS from dashboard'),
(13, 'Workflow Automation', 1899, 'Automation', 'Create custom CRM workflows'),
(14, 'Client Portal Access', 1599, 'Feature', 'Give clients limited access to CRM'),
(15, 'Custom Reports Builder', 2799, 'Analytics', 'Generate and export custom reports'),
(16, 'Customer Survey Tool', 999, 'Tool', 'Create and send surveys to clients'),
(17, 'Social Media Integration', 1999, 'Integration', 'Connect with Facebook and Instagram'),
(18, 'Third-party API Access', 2999, 'Integration', 'Connect CRM with external tools'),
(19, 'User Role Management', 1299, 'Security', 'Assign and restrict user access roles'),
(20, 'Multi-language Support', 1499, 'Feature', 'Use CRM in multiple languages');
SELECT * FROM products;

-- Table 4 Data Insertion
INSERT INTO campaign (ca_id, ca_name, ca_place, ca_start, ca_end) VALUES
(1, 'Summer Sale', 'Mumbai', '2025-04-01', '2025-04-15'),
(2, 'Diwali Bonanza', 'Delhi', '2025-10-20', '2025-11-05'),
(3, 'New Year Launch', 'Bangalore', '2025-12-25', '2026-01-10'),
(4, 'Festive Deals', 'Chennai', '2025-10-01', '2025-10-20'),
(5, 'Tech Week', 'Hyderabad', '2025-08-01', '2025-08-07'),
(6, 'Clearance Sale', 'Pune', '2025-07-10', '2025-07-20'),
(7, 'Monsoon Madness', 'Kolkata', '2025-06-15', '2025-06-30'),
(8, 'End of Season', 'Ahmedabad', '2025-09-01', '2025-09-10'),
(9, 'Republic Day Promo', 'Jaipur', '2025-01-20', '2025-01-27'),
(10, 'Startup Boost', 'Noida', '2025-02-05', '2025-02-15'),
(11, 'Valentine Vibes', 'Goa', '2025-02-10', '2025-02-14'),
(12, 'Mega Launch', 'Nagpur', '2025-03-01', '2025-03-10'),
(13, 'CRM Awareness', 'Surat', '2025-05-01', '2025-05-15'),
(14, 'Digital Drive', 'Lucknow', '2025-06-01', '2025-06-10'),
(15, 'Super September', 'Indore', '2025-09-05', '2025-09-15'),
(16, 'Black Friday', 'Chandigarh', '2025-11-22', '2025-11-30'),
(17, 'Year-End Blast', 'Bhopal', '2025-12-20', '2025-12-31'),
(18, 'Women’s Day Offer', 'Coimbatore', '2025-03-05', '2025-03-10'),
(19, 'UGADI UTSAV', 'Vizag', '2025-04-08', '2025-04-14'),
(20, 'Student Special', 'Patna', '2025-07-01', '2025-07-10');
SELECT * FROM campaign;

-- Table 5 Data Insertion
INSERT INTO leads (l_id, c_id, e_id, l_created, l_status) VALUES
(1, 1, 2, '2025-07-01', 'New'),
(2, 2, 4, '2025-07-02', 'In Progress'),
(3, 3, 5, '2025-07-03', 'Contacted'),
(4, 4, 3, '2025-07-04', 'Qualified'),
(5, 5, 6, '2025-07-05', 'New'),
(6, 6, 7, '2025-07-06', 'In Progress'),
(7, 7, 1, '2025-07-07', 'Disqualified'),
(8, 8, 8, '2025-07-08', 'New'),
(9, 9, 10, '2025-07-09', 'Qualified'),
(10, 10, 11, '2025-07-10', 'Contacted'),
(11, 11, 12, '2025-07-11', 'New'),
(12, 12, 9, '2025-07-12', 'In Progress'),
(13, 13, 14, '2025-07-13', 'Follow-up'),
(14, 14, 15, '2025-07-14', 'Contacted'),
(15, 15, 16, '2025-07-15', 'New'),
(16, 16, 17, '2025-07-16', 'Qualified'),
(17, 17, 13, '2025-07-17', 'In Progress'),
(18, 18, 18, '2025-07-18', 'Disqualified'),
(19, 19, 19, '2025-07-19', 'New'),
(20, 20, 20, '2025-07-20', 'Contacted');
SELECT * FROM leads;

-- Table 6 Data Insertion
INSERT INTO salesoppournities (so_id, l_id, p_id, p_value, stage) VALUES
(1, 1, 2, 5000, 'Prospecting'),
(2, 2, 5, 1300, 'Qualified'),
(3, 3, 8, 2900, 'Proposal Sent'),
(4, 4, 1, 2000, 'Negotiation'),
(5, 5, 3, 1000, 'Qualified'),
(6, 6, 4, 1500, 'Lost'),
(7, 7, 6, 1600, 'Prospecting'),
(8, 8, 7, 2000, 'Won'),
(9, 9, 10, 2500, 'Proposal Sent'),
(10, 10, 9, 800, 'Negotiation'),
(11, 11, 11, 2200, 'Qualified'),
(12, 12, 13, 1900, 'Won'),
(13, 13, 15, 2800, 'Lost'),
(14, 14, 16, 1000, 'Qualified'),
(15, 15, 12, 1000, 'Prospecting'),
(16, 16, 14, 1600, 'Proposal Sent'),
(17, 17, 17, 2000, 'Negotiation'),
(18, 18, 18, 3000, 'Lost'),
(19, 19, 19, 1300, 'Won'),
(20, 20, 20, 1500, 'Qualified');
SELECT * FROM salesoppournities;

-- Table 7 Data Insertion
INSERT INTO services (s_id, c_id, e_id, s_status, s_created) VALUES
(1, 1, 5, 'Pending', '2025-07-01'),
(2, 2, 8, 'In Progress', '2025-07-02'),
(3, 3, 3, 'Completed', '2025-07-03'),
(4, 4, 7, 'Cancelled', '2025-07-04'),
(5, 5, 10, 'Pending', '2025-07-05'),
(6, 6, 2, 'In Progress', '2025-07-06'),
(7, 7, 12, 'Completed', '2025-07-07'),
(8, 8, 6, 'Pending', '2025-07-08'),
(9, 9, 15, 'Cancelled', '2025-07-09'),
(10, 10, 1, 'Completed', '2025-07-10'),
(11, 11, 9, 'In Progress', '2025-07-11'),
(12, 12, 11, 'Pending', '2025-07-12'),
(13, 13, 4, 'Completed', '2025-07-13'),
(14, 14, 14, 'Pending', '2025-07-14'),
(15, 15, 13, 'In Progress', '2025-07-15'),
(16, 16, 17, 'Completed', '2025-07-16'),
(17, 17, 16, 'Pending', '2025-07-17'),
(18, 18, 19, 'Cancelled', '2025-07-18'),
(19, 19, 18, 'In Progress', '2025-07-19'),
(20, 20, 20, 'Completed', '2025-07-20');