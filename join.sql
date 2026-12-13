create database college;
use college;
create table department (dept_id int auto_increment primary key,
			             dept_name enum("mech","cse","eee","ece"),
						 hod varchar(50));
create table student(student_id int auto_increment primary key,
                     student_name varchar(50),
                     student_age int,
                     department_id int,
                     foreign key(department_id)references department(dept_id));
INSERT INTO department(dept_name, hod)VALUES("mech","Arun Kumar"),
                                            ("cse","Anitha Nair"),
                                            ("eee","Rajesh Pillai"),
											("ece","Meera Thomas");
SELECT * FROM department;
INSERT INTO student(student_name, student_age, department_id)VALUES("Aloki",22,2),
                                                                   ("Arya",21,2),
																   ("Rahul",20,1),
                                                                   ("Meera",23,4),
                                                                   ("Adithya",22,3),
																   ("Kiran",21,1);  
select * from student;  
select student_name,dept_name from student inner join department on student.department_id = department.dept_id;
select student_name,dept_name from student inner join department on student.department_id = department.dept_id where dept_name = "eee";
select count(student_name) as mech_total from student inner join department on student.department_id = department.dept_id where dept_name = "mech";
select dept_name,student_name from department right join student on student.department_id = department.dept_id;   
select dept_name,student_name from department left join student on student.department_id = department.dept_id;                                                                                                                             