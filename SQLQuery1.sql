USE Charles_Z2027207;

create table department_t 
(
	dept_no 	char(4) not null, 
	dept_name	char(25) not null, 
	location	char(30) null, 
	constraint pk_department_t primary key(dept_no)); 

create table employee_t 
(
	emp_no integer not null, 
	emp_fname	char(20) not null, 
	emp_lname	char(20) not null, 
	dept_no 	char(4) null, 
	constraint pk_employee_t primary key(emp_no), 
	constraint fk_employee_t foreign key(dept_no) references department_t); 

create table project_t 
(
	project_no	char(4) not null, 
	project_name 	char(15) not null, 
	budget		float	null, 
	constraint pk_project_t primary key(project_no)); 

create table works_on_t 
(
	emp_no		integer	not null, 
	project_no	char(4)	not null, 
	job			char(15) null, 
	enter_date	datetime null, 
	constraint pk_works_on_t primary key(emp_no, project_no), 
	constraint fk1_works_on_t foreign key(emp_no) references employee_t, 
	constraint fk2_works_on_t foreign key(project_no) references project_t);


	SELECT * 
	FROM department_t


	sp_help department_t

	sp_help works_on_t

