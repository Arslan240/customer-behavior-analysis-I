## 📌 Questions
1. How does order volume change over time?
2. Who are the top customers by activity?
3. Customer Aggregates
    What question it answers
    Who orders the most?
    Who spends the most?
    How often do customers return?
4. Are there seasonal patterns?
/*What does “normal behaviour” look like?*/

## 📊 Findings
- Order volume shows clear monthly fluctuations.
- A small subset of customers accounts for a large number of orders.
- Majority of customers are repeat buyers in this dataset.

## ❓ What confused me
- Grouping by Datetime returned 1 or 2 entities per group because of having seconds in the date time
- Empty rows in `Customer ID` column cause a problem in querying the aggregates of customers. Empty customer was the most active customer.
- In original dataset there was no column for total spent, so I had to decide if I should calculate it on the run or add a new column.
- Some entries in `Quantity` column are negative, they might indicate returns/refunds and they must be handled properly.
- Calculating time between customer orders required window functions, which I postponed.
- While plotting the `daily_order_volume` over two years made the plot janky with too much data points.
- Formatting large numbers like 100000 to notations like K / M notation for easier understanding and cleanre plots.

## 💡 What clicked
- Extract Date from Datetime and then group by it. Use `DATE()` function for daily trend.
- For Monthly trend use `strftime('%m', datetimevar)`.
- To get correct results use `NOT NULL` and entry must not be an empty string `''`.
- Because my dataset had around 1 million entries so I decided to add a new column `TotalAmount` for faster queries.
- For this small project, I decided to just use `ABS()` function for `Quantity` column.
- To get proper monthly trend I should use `strftime('%Y-%m)` instead of just using `strftime('%m)`, because it mixes Jan 2009 and Jan 2010 together.
- In real projects we avoid altering the table's structure. Rather we should do it in the query itself.
- Instead of plotting `daily_order_volume`, I decided to plot `monthly_order_volume`. And also converted string stored `Months` column to datetime object using `to_datetime()` function from pandas. Which made the distribution of background grid adjust according to the year starts and ends.
- I used `FuncFormatter` from `ticker` module of `matplotlib` to define a function which assigns K or M etc.

### What does “how often do customers return” mean?

👉 Time gap between a customer’s orders

Do customers come back in days, weeks, or months?
Are most customers one-time or repeat buyers?
This is called return frequency.
