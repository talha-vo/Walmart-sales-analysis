# Walmart Sales Analysis (Python + SQL)

This project looks at Walmart sales data and answers some simple business questions using **Python (Pandas)** for cleaning the data and **MySQL** for analysis.

## What this project does

1. Loads raw Walmart sales data (`Walmart.csv`) into a Jupyter Notebook.
2. Cleans the data using Python (removes duplicates, missing values, fixes formatting).
3. Pushes the cleaned data into a MySQL database.
4. Runs SQL queries in MySQL to answer real business questions (best payment methods, busiest days, top categories, profit, sales shifts, etc).

## Project Files

| File | What it is |
|---|---|
| `Walmart.csv` | Raw sales data |
| `Walmart.ipynb` | Jupyter Notebook with all the Python cleaning steps |
| `Mysql-Queries.sql` | All the SQL queries used for analysis |

## Dataset Columns

The dataset has these columns:

- `invoice_id` – unique id of the sale
- `Branch` – Walmart branch code
- `City` – city of the branch
- `category` – product category
- `unit_price` – price per unit
- `quantity` – number of units sold
- `date` – date of sale
- `time` – time of sale
- `payment_method` – how the customer paid (Cash, Credit card, Ewallet)
- `rating` – customer rating
- `profit_margin` – profit margin for that sale

## Steps I Followed

### 1. Data Cleaning (Python)
Using Pandas in Jupyter Notebook:
- Loaded the CSV file
- Checked for missing values and duplicates
- Removed duplicate rows
- Removed rows with missing values
- Cleaned the `unit_price` column (removed the `$` sign and converted it to a number)
- Created a new column `total` = `unit_price` × `quantity`

### 2. Loading Data into MySQL
- Connected Python to MySQL using `mysql-connector-python` and `SQLAlchemy`
- Created a database called `walmart_db`
- Pushed the cleaned data from Pandas into a MySQL table called `walmart`

### 3. Business Analysis (SQL)
Once the data was in MySQL, I answered these questions using SQL queries:

- **Q1:** Which payment methods are used the most, and how many items were sold with each?
- **Q2:** What is the highest rated product category in each branch?
- **Q3:** What is the busiest day of the week for each branch?
- **Q4:** How many items were sold in total for each payment method?
- **Q5:** What are the min, max, and average ratings for each category in each city?
- **Q6:** What is the total profit for each product category?
- **Q7:** What is the most commonly used payment method in each branch?
- **Q8:** How do sales look when split into Morning, Afternoon, and Evening?
- **Q9:** Which branch had the biggest drop in revenue compared to last year?

## Tools Used

- **Python** – Pandas
- **Jupyter Notebook** – for data cleaning and exploration
- **MySQL** – for storing data and running analysis queries
- **SQLAlchemy** – to connect Python with MySQL


## What I Learned

- How to clean messy real-world data using Pandas
- How to connect Python to a MySQL database
- How to write SQL queries to answer real business questions
- How to use window functions like `RANK()` in SQL
