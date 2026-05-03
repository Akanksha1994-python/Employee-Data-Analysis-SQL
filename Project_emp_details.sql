create database emp_details;
use emp_details;

CREATE TABLE Departments (
    id INT AUTO_INCREMENT PRIMARY KEY,         
    D_name VARCHAR(100) NOT NULL,                
    location VARCHAR(100)                      
);
CREATE TABLE Employees (
    id INT AUTO_INCREMENT PRIMARY KEY,         
    first_name VARCHAR(50) NOT NULL,           
    last_name VARCHAR(50) NOT NULL,            
    email VARCHAR(100) NOT NULL UNIQUE,        
    phone_number VARCHAR(20),                  
    hire_date DATE NOT NULL,                   
    job_title VARCHAR(50) NOT NULL,            
    department_id INT,                         
    FOREIGN KEY (department_id) REFERENCES Departments(id)
);
CREATE TABLE Projects (
    id INT AUTO_INCREMENT PRIMARY KEY,         
    P_name VARCHAR(100) NOT NULL,                
    P_Description TEXT,                          
    start_date DATE,                           
    end_date DATE,                             
    department_id INT,                        
    FOREIGN KEY (department_id) REFERENCES Departments(id) 
);

CREATE TABLE Timesheets (
    id INT AUTO_INCREMENT PRIMARY KEY,         
    employee_id INT,                           
    project_id INT,                            
    date_ts DATE NOT NULL,                        
    hours DECIMAL(5, 2) NOT NULL,              
    FOREIGN KEY (employee_id) REFERENCES Employees(id),   
    FOREIGN KEY (project_id) REFERENCES Projects(id)      
);

INSERT INTO Departments (D_name, location) VALUES
('HR', 'New York'),           
('Finance', 'Chicago'),       
('Engineering', 'San Francisco'), 
('Marketing', 'Los Angeles'), 
('Sales', 'Boston'),
('IT Support', 'San Diego'), 
('Legal', 'Seattle'),        
('Operations', 'Houston'),   
('Customer Service','Miami');

INSERT INTO Employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id) VALUES
('John', 'Doe', 'john.doe@example.com', '555-1234', '2022-01-15', 'Manager',1),
('Jane', 'Smith', 'jane.smith@example.com', '555-2345', '2021-06-22', 'Developer',3),
('Tom', 'Brown', 'tom.brown@example.com', '555-3456', '2020-09-12', 'Manager',2),
('Lucy', 'Davis', 'lucy.davis@example.com', '555-4567', '2019-11-02', 'Developer',4),
('Mark', 'Taylor', 'mark.taylor@example.com', '555-5678', '2018-08-30', 'Sales Rep',5),
('Emma', 'Watson', 'emma.watson@example.com', '555-8765', '2020-05-14', 'Manager',6),
('David', 'Miller', 'david.miller@example.com', '555-7654', '2019-04-20', 'Developer',6),
('Sophia', 'Wilson', 'sophia.wilson@example.com', '555-6543', '2018-12-01', 'Manager',7),
('Liam', 'Johnson', 'liam.johnson@example.com', '555-5432', '2021-07-17', 'Developer',7),
('Olivia', 'Martinez', 'olivia.martinez@example.com', '555-4321', '2022-09-09', 'HR Specialist',1),
('Lucas', 'Garcia', 'lucas.garcia@example.com', '555-3210', '2023-02-22', 'Marketing Analyst',4),
('Mia', 'Davis', 'mia.davis@example.com', '555-2109', '2023-03-15', 'Sales Rep',5),
('James', 'Brown', 'james.brown@example.com', '555-1098', '2021-10-11', 'Operations Manager',8),
('Isabella', 'Rodriguez', 'isabella.rodriguez@example.com', '555-0987', '2017-08-06', 'Customer Service Rep',9);

INSERT INTO Projects (P_name, P_Description, start_date, end_date, department_id) VALUES
('Project A', 'HR system overhaul', '2023-01-01', '2023-12-31',1),
('Project B', 'Financial Audit', '2023-03-01', '2023-12-01',2),
('Project C', 'New App Development', '2023-05-01', '2024-01-31',3),
('Project D', 'Marketing Campaign', '2023-07-01', '2023-11-30',4),
('Project E', 'Sales Platform Upgrade', '2023-09-01', '2024-06-30',5),
('Project F', 'IT Infrastructure Upgrade', '2023-04-01', '2023-12-31',6),
('Project G', 'Legal Compliance Audit', '2023-07-01', '2023-12-01',7),
('Project H', 'Operations Workflow Optimization', '2023-05-15', '2023-12-31',8),
('Project I', 'Customer Feedback System', '2023-06-01', '2024-03-31',9),
('Project J', 'Cloud Migration', '2023-09-01', '2024-05-31',6);

INSERT INTO Timesheets (employee_id, project_id, date_ts, hours) VALUES
(1, 1, '2023-02-15',8.0),
(2, 3, '2023-05-10',6.5),
(2, 3, '2023-05-11',7.0),
(3, 2, '2023-03-20',8.0),
(4, 4, '2023-08-10',5.5),
(4, 4, '2023-08-11',7.5),
(5, 5, '2023-10-15',6.0),
(6, 6, '2023-06-15',7.5), 
(7, 6, '2023-06-16',8.0), 
(7, 6, '2023-06-17',6.5),
(8, 7, '2023-08-01',8.0), 
(9, 7, '2023-08-02',7.0), 
(9, 7, '2023-08-03',8.5),
(10, 1, '2023-04-01',8.0), 
(11, 4, '2023-05-22',6.0), 
(11, 4, '2023-05-23',5.5),
(12, 5, '2023-09-15',7.0), 
(13, 8, '2023-07-05',6.5), 
(13, 8, '2023-07-06',8.0),
(14, 9, '2023-07-10',6.0), 
(14, 9, '2023-07-11',6.5),
(1, 3, '2023-06-12',7.5), 
(1, 3, '2023-06-13',8.0),
(2, 3, '2023-06-14',7.0);

select * from projects;
select * from employees;
select * from timesheets;
select * from departments;

-- Question 1. Find out the working location of each employee
select e.first_name, d.location
from employees as e inner join departments as d
on e.department_id = d.id;


-- Question 2. Create salary column and update salary
-- D1 → 40K
-- D2 → 30K
-- D3 → 55K
-- D4 → 60K
-- D5 → 75K
-- D6 → 100K
-- D7 → 125K
-- D8 → 130K
-- D9 → 150K

alter table emp_details.departments
add column salary int;

update emp_details.departments
set salary = case d_name
when "HR" then 40000
when "Finance" then 30000
when "Engineering" then 55000
when "Marketing" then 60000
when "sales" then 75000
when "IT Support" then 100000
when "Legal" then 125000
when "Operations" then 130000
when "Customer Service" then 150000
end;
select * from departments;

-- Question 3. Find which project the employee is working on
select e.first_name, p.p_name
from employees as e inner join timesheets as t on e.id = t.employee_id
inner join projects as p on p.id = t.project_id and e.department_id = p.department_id;

-- Question 4- Find out the total hours worked on each project by each employee.
select e.first_name, p.p_name, sum(t.hours) as Total_Hours
from employees as e  inner join timesheets as t
on e.id  = t.employee_id  inner join projects as p on  p.id = t.project_id
group by e.first_name, p.p_name;

----------- Question 5- Find those employees who have not worked on any of the projects.
select e.first_name, p.p_name, p.p_description
from employees as e inner join timesheets as t on e.id = t.employee_id 
inner join projects as p on p.id = t.project_id where t.project_id is null;

-- Question 6- Find the maximum hours worked on which project.
select p.p_name, max(t.hours) as Max_hours
from projects as p inner join timesheets as t
on t.project_id = p.id
group by p.p_name
order by max_hours desc limit 1;


-- Question 7 Create a view which stores employees, department names & their respective salaries.

create or replace view employee_dep_salary as 
select e.first_name, d.d_name, d.salary
from employees as e inner join  departments as d on e.department_id = d.id;

select *  from employee_dep_salary;

-- Question 8. Create a view which stores the projects allocated to each employee
create or replace view employees_project as
select e.first_name, p.p_name
from employees as e inner join timesheets as t on e.id = t.employee_id 
inner join projects as p on p.id = t.project_id;

select * from employees_project;

-- Question 9. Find the employees who have worked more than 20 hours on a single project.
select e.first_name, p.p_name, sum(t.hours) as total_hours
from employees as e inner join timesheets as t on t.employee_id = e.id inner join projects as p on t.project_id = p.id
group by e.first_name, p.p_name
having total_hours > 20;

-- Question 10. Create a query that classifies employees based on their job titles as 'Manager','Developer', or 'Other'.
select first_name, last_name, job_title
from emp_details.employees;

-- Question 11. Retrieve a list of employees who worked on multiple projects.
select e.first_name, count(distinct p.id) as project_count
from employees as e inner join projects as p
on e.id = p.id  group by e.first_name having project_count > 1;

-- Question 12. Retrieve each employee’s total hours worked on projects, and show the rank of each employee based on total hours worked.

select e.first_name, e.last_name, p.P_name, p.P_Description, sum(t.hours) as Total_hours,
rank () over(partition by p.P_name order by sum(t.hours)) as Rank_hours
from employees as e inner join projects as p on e.department_id = p.department_id 
inner join timesheets as t on p.id = t.project_id
group by e.first_name, e.last_name, p.P_name, p.P_Description;


-- Question 13. List all employees whose total hours worked are above the overall average using subquery.
select e.first_name, sum(t.hours) as Total_hours
from employees as e inner join timesheets as t
on t.employee_id = e.id
group by e.first_name
having Total_hours > (select avg(hours) from timesheets);

-- Question 14. Update the Employees table by changing the job_title of all employees working in the 'Engineering' department to 'Senior Developer', 

update employees as e inner join departments as d
on e.id = d.id
set e.job_title = "Sr. Developer" where d.d_name = "Engineering"
and e.job_title Not in ("Manager", "HR Specialist");


-- Question 15. Find out which department has the highest average employee salary.
select d_name, salary
from departments
where salary > (select avg(salary) from departments);






