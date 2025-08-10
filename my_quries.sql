Q1 A) Find 3rd lowest salary from employee table
Ans: SELECT DISTINCT salary
FROM employee
ORDER BY salary ASC
LIMIT 2, 1;

Explanation:

DISTINCT ensures duplicate salaries are not counted multiple times.

LIMIT 2, 1 means skip the first 2 lowest salaries and return the next one (3rd lowest).

Q1 B) Find second lowest salary from employee table using subquery
Ans:SELECT MIN(salary) AS second_lowest
FROM employee
WHERE salary > (
    SELECT MIN(salary) 
    FROM employee
);

Explanation:

Inner query gets the minimum salary.

Outer query finds the minimum salary greater than that — i.e., the second lowest.

Q1 C) Find pending balance from account table with given conditions
Conditions:
Show average pending balance.

Only active accounts.

Group by OPEN_BRANCH_ID.

Only branches where pending balance < 4300.

Ans:

SELECT OPEN_BRANCH_ID, 
       AVG(PENDING_BALANCE) AS avg_pending_balance
FROM account
WHERE STATUS = 'ACTIVE'
GROUP BY OPEN_BRANCH_ID
HAVING AVG(PENDING_BALANCE) < 4300;

Explanation:

WHERE STATUS = 'ACTIVE' filters active accounts.

GROUP BY OPEN_BRANCH_ID groups by branch.

HAVING is used to filter groups after aggregation.


Q1 D) Pagination query

Ans:

SELECT *
FROM employee
ORDER BY employee_id
LIMIT 10 OFFSET 20;

Explanation:

LIMIT 10 OFFSET 20 means skip the first 20 records and return the next 10.

This is page 3 if each page shows 10 records (OFFSET = (page_no - 1) * page_size).

Q1 E) Find total number of branches (including head branch)

Ans:
SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS total_branches
FROM account;


Explanation:

DISTINCT ensures unique branch IDs are counted once.

This includes the head branch because it's just another OPEN_BRANCH_ID in the table.