/* How does order volume change over time?
/*Who are the top customers by activity?
Customer Aggregates
    What question it answers
    Who orders the most?
    Who spends the most?
    How often do customers return?
*/
/*Are there seasonal patterns?
/*What does “normal behaviour” look like?*/
/*Basic Cohort Analysis (Groups of people)*/


SELECT * FROM retail2

/** QUESTION 1 **/

/** how does order volume change over time -- DAILY TREND */
SELECT DATE(InvoiceDate) AS Date, COUNT(DISTINCT Invoice) AS Orders FROM retail2
GROUP BY DATE(InvoiceDate)
ORDER BY DATE(InvoiceDate)

/** how does order volume change over time -- MONTHLY TREND */
SELECT strftime('%Y-%m',InvoiceDate) As Month, COUNT(DISTINCT Invoice) AS Orders FROM retail2
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY Month

SELECT strftime('%Y-%m',InvoiceDate) As Month, COUNT(DISTINCT Invoice) AS Orders FROM retail2
WHERE strftime('%Y',InvoiceDate) == '2010'
GROUP BY strftime('%Y-%m', InvoiceDate)

/** how does order volume change over time -- YEARLY TREND */
SELECT strftime('%Y', InvoiceDate) AS Year, COUNT(DISTINCT Invoice) FROM retail2
GROUP BY strftime('%Y',InvoiceDate)                           

/** QUESTION 2 **/
/**Customer Aggregates**/

/*Who Orders the most?*/
SELECT `Customer ID` AS CustomerID, COUNT(Distinct Invoice) as Orders FROM retail2
WHERE `Customer ID` IS NOT NULL AND `Customer ID` != ''
GROUP BY `Customer ID`



/*Who Spends the most*/

/*Now to calculate who spends the most we need to calculate amount spend for each row. This dataset is substantial so 
we'll add a new row*/
ALTER TABLE retail2 ADD COLUMN TotalAmount REAL

/**Now we populate it*/
UPDATE retail2
SET TotalAmount = ROUND(ABS(`Quantity` * `Price`),2)
SELECT * FROM retail2 

SELECT `Customer ID` AS CustomerID, ROUND(SUM(TotalAmount),2) AS TotalSpend FROM retail2
WHERE `Customer ID` IS NOT NULL AND `Customer ID` != ''
GROUP BY `Customer ID`

SELECT * FROM retail2

/*How often do customers return?
1. Calculate if a customer has more than 1 order (easy way)
2. Calculate the difference of days/months between orders of the same customer (Uses window functions) 
Will do it in a future project*/

SELECT `Customer ID`, COUNT(DISTINCT Invoice) AS Orders FROM retail2
WHERE `Customer ID` IS NOT NULL AND `Customer ID` != '' 
GROUP BY `Customer ID`
HAVING COUNT(DISTINCT Invoice) > 2

/*We'll use simple way to calculate how many return customers we have. Using conditional aggregation*/
/*So we have 1461 One time customers and 4481 repeat customers, which shows there are more repeat customers*/
SELECT ReturnCustomer, COUNT(ReturnCustomer) FROM (
SELECT
*,
  CASE 
    WHEN TotalOrders = 1 THEN 'One Time' ELSE 'Repeat' 
  END
  AS ReturnCustomer
FROM
(SELECT `Customer ID`,COUNT(DISTINCT(Invoice)) AS TotalOrders FROM retail2
WHERE `Customer ID` IS NOT NULL AND `Customer ID` != ''
GROUP BY `Customer ID`)
)
GROUP BY ReturnCustomer
