create table employees(
    emp_id number(5) primary key,
    emp_name varchar2(50) not null,
    email varchar2(50) unique,
    salary decimal(10,2),
    phone_number number(15),
    gender varchar2(5),
    hire_date date,
    date_of_birth date,
    job_title varchar2(50),
    manager_id number(5),
    department_id number(10),

    constraint deptcons foreign key(department_id) references departments(dept_id)
);

create table departments(
    dept_id number(5) primary key,
    dept_name varchar2(50),
    location varchar2(50)

);

create table salaries(
    salary_id number(5) primary key,
    emp_id number(5),
    salary decimal(10,2),
    effective_from date,
    effective_to date,

    constraint emp_id_con foreign key(emp_id) references employees(emp_id)
);

alter table employees add constraint gendercon check (gender IN ('Male','Female','Other'));
alter table employees modify gender varchar2(10);

insert into employees values(1,'veeralakshmi','veera@gmail.com',80000,7678545782,'Female','11-08-2020','01-03-1999','SQL Developer',2,1);

insert into departments values(1,'IT','Chennai');

INSERT INTO departments VALUES (2, 'Human Resources', 'Bangalore');
INSERT INTO departments VALUES (3, 'Finance', 'Hyderabad');
INSERT INTO departments VALUES (4, 'Sales', 'Mumbai');
INSERT INTO departments VALUES (5, 'Marketing', 'Delhi');
INSERT INTO departments VALUES (6, 'Research and Development', 'Pune');
INSERT INTO departments VALUES (7, 'Customer Support', 'Coimbatore');
INSERT INTO departments VALUES (8, 'Administration', 'Kochi');
INSERT INTO departments VALUES (9, 'Operations', 'Ahmedabad');
INSERT INTO departments VALUES (10, 'Quality Assurance', 'Chennai');
INSERT INTO departments VALUES (11, 'Procurement', 'Jaipur');
INSERT INTO departments VALUES (12, 'Legal', 'Kolkata');
INSERT INTO departments VALUES (13, 'Business Intelligence', 'Noida');
INSERT INTO departments VALUES (14, 'Product Management', 'Visakhapatnam');
INSERT INTO departments VALUES (15, 'Training and Development', 'Mysore');

INSERT INTO employees VALUES (1,'Veeralakshmi','veera@gmail.com',80000,7678545782,'Female',TO_DATE('08-11-2020','MM-DD-YYYY'),TO_DATE('03-01-1999','MM-DD-YYYY'),'SQL Developer',2,1);

INSERT INTO employees VALUES (2,'Arun Kumar','arun@gmail.com',120000,9876543210,'Male',TO_DATE('01-15-2018','MM-DD-YYYY'),TO_DATE('06-12-1992','MM-DD-YYYY'),'IT Manager',NULL,1);

INSERT INTO employees VALUES (3,'Priya Sharma','priya@gmail.com',75000,9876543211,'Female',TO_DATE('02-20-2020','MM-DD-YYYY'),TO_DATE('09-08-1996','MM-DD-YYYY'),'HR Executive',2,2);

INSERT INTO employees VALUES (4,'Karthik Raj','karthik@gmail.com',70000,9876543212,'Male',TO_DATE('03-18-2021','MM-DD-YYYY'),TO_DATE('07-25-1998','MM-DD-YYYY'),'Accountant',2,3);

INSERT INTO employees VALUES (5,'Divya','divya@gmail.com',68000,9876543213,'Female',TO_DATE('04-10-2022','MM-DD-YYYY'),TO_DATE('11-14-1999','MM-DD-YYYY'),'Sales Executive',2,4);

INSERT INTO employees VALUES (6,'Vignesh','vignesh@gmail.com',72000,9876543214,'Male',TO_DATE('05-22-2021','MM-DD-YYYY'),TO_DATE('01-17-1997','MM-DD-YYYY'),'Marketing Executive',2,5);

INSERT INTO employees VALUES (7,'Nandhini','nandhini@gmail.com',85000,9876543215,'Female',TO_DATE('06-05-2019','MM-DD-YYYY'),TO_DATE('03-18-1995','MM-DD-YYYY'),'Research Analyst',2,6);

INSERT INTO employees VALUES (8,'Suresh','suresh@gmail.com',65000,9876543216,'Male',TO_DATE('07-12-2023','MM-DD-YYYY'),TO_DATE('10-09-2000','MM-DD-YYYY'),'Support Engineer',3,7);

INSERT INTO employees VALUES (9,'Meena','meena@gmail.com',64000,9876543217,'Female',TO_DATE('08-30-2022','MM-DD-YYYY'),TO_DATE('04-20-1999','MM-DD-YYYY'),'Admin Executive',3,8);

INSERT INTO employees VALUES (10,'Ajith','ajith@gmail.com',83000,9876543218,'Male',TO_DATE('09-14-2020','MM-DD-YYYY'),TO_DATE('08-11-1996','MM-DD-YYYY'),'Operations Analyst',2,9);

INSERT INTO employees VALUES (11,'Anitha','anitha@gmail.com',69000,9876543219,'Female',TO_DATE('10-18-2021','MM-DD-YYYY'),TO_DATE('02-16-1998','MM-DD-YYYY'),'QA Engineer',2,10);

INSERT INTO employees VALUES (12,'Rahul','rahul@gmail.com',76000,9876543220,'Male',TO_DATE('11-21-2020','MM-DD-YYYY'),TO_DATE('05-06-1995','MM-DD-YYYY'),'Procurement Officer',2,11);

INSERT INTO employees VALUES (13,'Aarthi','aarthi@gmail.com',72000,9876543221,'Female',TO_DATE('12-09-2022','MM-DD-YYYY'),TO_DATE('09-28-1999','MM-DD-YYYY'),'Legal Associate',2,12);

INSERT INTO employees VALUES (14,'Bharath','bharath@gmail.com',87000,9876543222,'Male',TO_DATE('01-11-2021','MM-DD-YYYY'),TO_DATE('12-03-1994','MM-DD-YYYY'),'BI Developer',2,13);

INSERT INTO employees VALUES (15,'Keerthana','keerthana@gmail.com',79000,9876543223,'Female',TO_DATE('02-24-2022','MM-DD-YYYY'),TO_DATE('06-18-1998','MM-DD-YYYY'),'Product Analyst',2,14);

INSERT INTO employees VALUES (16,'Santhosh','santhosh@gmail.com',74000,9876543224,'Male',TO_DATE('03-15-2021','MM-DD-YYYY'),TO_DATE('07-07-1997','MM-DD-YYYY'),'Trainer',2,15);

INSERT INTO employees VALUES (17,'Monisha','monisha@gmail.com',70000,9876543225,'Female',TO_DATE('04-19-2023','MM-DD-YYYY'),TO_DATE('01-15-2000','MM-DD-YYYY'),'SQL Developer',2,1);

INSERT INTO employees VALUES (18,'Prakash','prakash@gmail.com',73000,9876543226,'Male',TO_DATE('05-25-2022','MM-DD-YYYY'),TO_DATE('04-10-1998','MM-DD-YYYY'),'HR Specialist',3,2);

INSERT INTO employees VALUES (19,'Swathi','swathi@gmail.com',71000,9876543227,'Female',TO_DATE('06-18-2021','MM-DD-YYYY'),TO_DATE('08-23-1997','MM-DD-YYYY'),'Finance Analyst',4,3);

INSERT INTO employees VALUES (20,'Manoj','manoj@gmail.com',68000,9876543228,'Male',TO_DATE('07-20-2022','MM-DD-YYYY'),TO_DATE('09-19-1999','MM-DD-YYYY'),'Sales Executive',5,4);

INSERT INTO employees VALUES (21,'Sneha','sneha@gmail.com',70000,9876543229,'Female',TO_DATE('08-17-2023','MM-DD-YYYY'),TO_DATE('10-12-2000','MM-DD-YYYY'),'Marketing Analyst',6,5);

INSERT INTO employees VALUES (22,'Mohan','mohan@gmail.com',90000,9876543230,'Male',TO_DATE('09-09-2019','MM-DD-YYYY'),TO_DATE('03-21-1994','MM-DD-YYYY'),'Research Engineer',7,6);

INSERT INTO employees VALUES (23,'Gayathri','gayathri@gmail.com',65000,9876543231,'Female',TO_DATE('10-13-2022','MM-DD-YYYY'),TO_DATE('11-29-1999','MM-DD-YYYY'),'Support Executive',8,7);

INSERT INTO employees VALUES (24,'Ashok','ashok@gmail.com',69000,9876543232,'Male',TO_DATE('11-28-2021','MM-DD-YYYY'),TO_DATE('01-30-1998','MM-DD-YYYY'),'Admin Officer',9,8);

INSERT INTO employees VALUES (25,'Deepa','deepa@gmail.com',74000,9876543233,'Female',TO_DATE('12-12-2020','MM-DD-YYYY'),TO_DATE('02-22-1996','MM-DD-YYYY'),'Operations Executive',10,9);

INSERT INTO employees VALUES (26,'Saravanan','saravanan@gmail.com',78000,9876543234,'Male',TO_DATE('01-08-2021','MM-DD-YYYY'),TO_DATE('05-14-1997','MM-DD-YYYY'),'QA Lead',11,10);

INSERT INTO employees VALUES (27,'Janani','janani@gmail.com',72000,9876543235,'Female',TO_DATE('02-16-2022','MM-DD-YYYY'),TO_DATE('07-25-1998','MM-DD-YYYY'),'Procurement Executive',12,11);

INSERT INTO employees VALUES (28,'Rohini','rohini@gmail.com',76000,9876543236,'Female',TO_DATE('03-29-2023','MM-DD-YYYY'),TO_DATE('09-08-2000','MM-DD-YYYY'),'Legal Officer',13,12);

INSERT INTO employees VALUES (29,'Kiran','kiran@gmail.com',82000,9876543237,'Male',TO_DATE('04-07-2021','MM-DD-YYYY'),TO_DATE('12-17-1996','MM-DD-YYYY'),'BI Analyst',14,13);

INSERT INTO employees VALUES (30,'Ramesh','ramesh@gmail.com',130000,9876543238,'Male',TO_DATE('05-15-2017','MM-DD-YYYY'),TO_DATE('01-05-1991','MM-DD-YYYY'),'General Manager',NULL,1);

INSERT INTO employees VALUES (31,'Kavitha','kavitha@gmail.com',78000,9876543239,'Female',TO_DATE('06-21-2022','MM-DD-YYYY'),TO_DATE('06-11-1998','MM-DD-YYYY'),'Product Manager',30,14);

INSERT INTO employees VALUES (32,'Vijay','vijay@gmail.com',81000,9876543240,'Male',TO_DATE('07-10-2021','MM-DD-YYYY'),TO_DATE('08-21-1997','MM-DD-YYYY'),'Training Coordinator',30,15);

INSERT INTO employees VALUES (33,'Anu','anu@gmail.com',69000,9876543241,'Female',TO_DATE('08-25-2023','MM-DD-YYYY'),TO_DATE('03-06-2000','MM-DD-YYYY'),'SQL Developer',2,1);

INSERT INTO employees VALUES (34,'Gokul','gokul@gmail.com',71000,9876543242,'Male',TO_DATE('09-19-2022','MM-DD-YYYY'),TO_DATE('11-11-1999','MM-DD-YYYY'),'HR Executive',3,2);

INSERT INTO employees VALUES (35,'Reshma','reshma@gmail.com',73000,9876543243,'Female',TO_DATE('10-04-2021','MM-DD-YYYY'),TO_DATE('02-14-1998','MM-DD-YYYY'),'Finance Executive',4,3);

INSERT INTO employees VALUES (36,'Dinesh','dinesh@gmail.com',110000,9876543244,'Male',TO_DATE('11-18-2018','MM-DD-YYYY'),TO_DATE('09-09-1993','MM-DD-YYYY'),'Senior Technical Lead',NULL,1);

INSERT INTO employees VALUES (37,'Harish','harish@gmail.com',78000,9876543245,'Male',TO_DATE('12-08-2022','MM-DD-YYYY'),TO_DATE('04-18-1999','MM-DD-YYYY'),'Backend Developer',36,1);

INSERT INTO employees VALUES (38,'Lakshmi','lakshmi@gmail.com',76000,9876543246,'Female',TO_DATE('01-27-2023','MM-DD-YYYY'),TO_DATE('05-29-2000','MM-DD-YYYY'),'Frontend Developer',36,1);

INSERT INTO employees VALUES (39,'Yogesh','yogesh@gmail.com',79000,9876543247,'Male',TO_DATE('02-14-2022','MM-DD-YYYY'),TO_DATE('10-25-1997','MM-DD-YYYY'),'Cloud Engineer',36,1);

INSERT INTO employees VALUES (40,'Pooja','pooja@gmail.com',75000,9876543248,'Female',TO_DATE('03-06-2021','MM-DD-YYYY'),TO_DATE('07-17-1998','MM-DD-YYYY'),'Data Engineer',36,13);


insert into salaries values(1,1,80000,'08-11-2020',NULL);

INSERT ALL
INTO salaries VALUES (3,2,110000,TO_DATE('01-15-2018','MM-DD-YYYY'),TO_DATE('12-31-2021','MM-DD-YYYY'))
INTO salaries VALUES (4,2,120000,TO_DATE('01-01-2022','MM-DD-YYYY'),NULL)

INTO salaries VALUES (5,3,68000,TO_DATE('02-20-2020','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (6,3,75000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (7,4,65000,TO_DATE('03-18-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (8,4,70000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (9,5,63000,TO_DATE('04-10-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (10,5,68000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (11,6,68000,TO_DATE('05-22-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (12,6,72000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (13,7,80000,TO_DATE('06-05-2019','MM-DD-YYYY'),TO_DATE('12-31-2021','MM-DD-YYYY'))
INTO salaries VALUES (14,7,85000,TO_DATE('01-01-2022','MM-DD-YYYY'),NULL)

INTO salaries VALUES (15,8,60000,TO_DATE('07-12-2023','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (16,8,65000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (17,9,60000,TO_DATE('08-30-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (18,9,64000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (19,10,78000,TO_DATE('09-14-2020','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (20,10,83000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (21,11,65000,TO_DATE('10-18-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (22,11,69000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (23,12,72000,TO_DATE('11-21-2020','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (24,12,76000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (25,13,68000,TO_DATE('12-09-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (26,13,72000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (27,14,82000,TO_DATE('01-11-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (28,14,87000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (29,15,74000,TO_DATE('02-24-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (30,15,79000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (31,16,70000,TO_DATE('03-15-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (32,16,74000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (33,17,65000,TO_DATE('04-19-2023','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (34,17,70000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (35,18,69000,TO_DATE('05-25-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (36,18,73000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (37,19,66000,TO_DATE('06-18-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (38,19,71000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (39,20,64000,TO_DATE('07-20-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (40,20,68000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)
SELECT * FROM dual;

INSERT ALL
INTO salaries VALUES (41,21,65000,TO_DATE('08-17-2023','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (42,21,70000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (43,22,85000,TO_DATE('09-09-2019','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (44,22,90000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (45,23,60000,TO_DATE('10-13-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (46,23,65000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (47,24,65000,TO_DATE('11-28-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (48,24,69000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (49,25,70000,TO_DATE('12-12-2020','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (50,25,74000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (51,26,74000,TO_DATE('01-08-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (52,26,78000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (53,27,68000,TO_DATE('02-16-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (54,27,72000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (55,28,72000,TO_DATE('03-29-2023','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (56,28,76000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (57,29,77000,TO_DATE('04-07-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (58,29,82000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (59,30,120000,TO_DATE('05-15-2017','MM-DD-YYYY'),TO_DATE('12-31-2021','MM-DD-YYYY'))
INTO salaries VALUES (60,30,130000,TO_DATE('01-01-2022','MM-DD-YYYY'),NULL)

INTO salaries VALUES (61,31,73000,TO_DATE('06-21-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (62,31,78000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (63,32,76000,TO_DATE('07-10-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (64,32,81000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (65,33,64000,TO_DATE('08-25-2023','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (66,33,69000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (67,34,66000,TO_DATE('09-19-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (68,34,71000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (69,35,68000,TO_DATE('10-04-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (70,35,73000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

INTO salaries VALUES (71,36,100000,TO_DATE('11-18-2018','MM-DD-YYYY'),TO_DATE('12-31-2021','MM-DD-YYYY'))
INTO salaries VALUES (72,36,110000,TO_DATE('01-01-2022','MM-DD-YYYY'),NULL)

INTO salaries VALUES (73,37,73000,TO_DATE('12-08-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (74,37,78000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (75,38,71000,TO_DATE('01-27-2023','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (76,38,76000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (77,39,74000,TO_DATE('02-14-2022','MM-DD-YYYY'),TO_DATE('12-31-2023','MM-DD-YYYY'))
INTO salaries VALUES (78,39,79000,TO_DATE('01-01-2024','MM-DD-YYYY'),NULL)

INTO salaries VALUES (79,40,70000,TO_DATE('03-06-2021','MM-DD-YYYY'),TO_DATE('12-31-2022','MM-DD-YYYY'))
INTO salaries VALUES (80,40,75000,TO_DATE('01-01-2023','MM-DD-YYYY'),NULL)

SELECT * FROM dual;

select * from employees;

select * from departments;

select * from salaries;