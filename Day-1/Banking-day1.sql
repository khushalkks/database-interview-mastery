/******************************************************************************
Welcome to GDB Online.
GDB online is an online compiler and debugger tool for C, C++, Python, Java, PHP, Ruby, Perl,
C#, OCaml, VB, Swift, Pascal, Fortran, Haskell, Objective-C, Assembly, HTML, CSS, JS, SQLite, Prolog.
Code, Compile, Run and Debug online from anywhere in world.

*******************************************************************************/
/* Enter your sql queries here */
/* Create database table */

-- # Day 01: Database Transactions & ACID Properties

-- ## Interview Question
-- A bank has two accounts:
-- - Rahul: ₹10,000
-- - Priya: ₹2,000

-- Rahul transfers ₹5,000 to Priya. Write an SQL transaction that ensures both debit and credit operations succeed together. If any operation fails, rollback the entire transaction.

-- ## Theory: Database Transaction
-- A transaction is a group of SQL operations executed as one logical unit. Either all operations succeed or none are applied.

-- ## ACID Properties

-- 1. **Atomicity:** All operations succeed or none.
-- 2. **Consistency:** Database remains in a valid state.
-- 3. **Isolation:** Concurrent transactions do not interfere incorrectly.
-- 4. **Durability:** Committed changes are permanently saved.

-- ## SQL Commands

-- - `START TRANSACTION` – Begins a transaction.
-- - `COMMIT` – Saves changes.
-- - `ROLLBACK` – Cancels uncommitted changes.

-- ## SQL Implementation

-- *Note: In production, check affected rows after each UPDATE and rollback if either operation fails.*

-- ## Expected Output

-- | Account | Before | After |
-- |---|---:|---:|
-- | Rahul | ₹10,000 | ₹5,000 |
-- | Priya | ₹2,000 | ₹7,000 |

-- **Total balance remains ₹12,000.**

-- ## Key Interview Points
-- - InnoDB supports transactions in MySQL.
-- - `SELECT ... FOR UPDATE` locks selected rows.
-- - Deadlock occurs when transactions wait on each other's locks.
-- - MySQL InnoDB default isolation level: `REPEATABLE READ`.

-- **Key Takeaway:** ACID properties ensure reliable and consistent database transactions.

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
