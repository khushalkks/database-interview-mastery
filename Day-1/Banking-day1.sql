/******************************************************************************
Welcome to GDB Online.
GDB online is an online compiler and debugger tool for C, C++, Python, Java, PHP, Ruby, Perl,
C#, OCaml, VB, Swift, Pascal, Fortran, Haskell, Objective-C, Assembly, HTML, CSS, JS, SQLite, Prolog.
Code, Compile, Run and Debug online from anywhere in world.

*******************************************************************************/
/* Enter your sql queries here */
/* Create database table */

create Database interview_Mastery
use interview_Mastery

 /* create account table */
 
create table account (
account_id int PRIMARY KEY,
account_holder VARCHAR(100),
balance DECIMAL(20,2)
)ENIGINE = InnDB


     /* Insert the value */
     
Insert into account values
(101 , 'khushal' , 10000.00),
(102 , 'Rudra' , 7000.00)

    /*udate the trancition*/
    
start Transction

update account
set balance = balance - 5000
where account_id = 101
and balance >= 5000

update account
set balance = balance + 5000
where account_id = 102

commit

                  /*output*/
                  
select *from account
