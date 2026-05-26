
# 📊 SQL Window Functions — Airline Database

> **Phase 2 of my SQL Airline Analysis project** — focused entirely on advanced window functions using a PostgreSQL airline database.
> Phase 1 → [sql-airline-analysis](https://github.com/saisandeep-analytics/sql-airline-analysis)

-----

## 🗂️ About This Project

This project contains **25 structured SQL practice questions** across 5 window function categories, all solved using the Skillovilla PostgreSQL Airline Database.

Since the live database is platform-specific, I’ve included:

- ✅ All queries as `.sql` files (organized by category)
- ✅ Screenshots of query outputs from the Skillovilla playground
- ✅ A full question bank in markdown format

Each question was solved using one or more of these patterns:

- **Single Query** — direct window function with no subquery
- **Subquery** — window function wrapped inside or outside a subquery
- **CTE (Common Table Expression)** — cleaner multi-step logic using `WITH`

-----

## 🗃️ Database Context

The Airline database includes the following key tables:

|Table |Description |
|----------------|---------------------------------------------------------------------------------|
|`flights` |Flight details — flight_id, departure_airport, scheduled_departure, aircraft_code|
|`ticket_flights`|Ticket revenue — flight_id, amount |
|`bookings` |Booking records — book_ref, book_date, total_amount |
|`aircrafts` |Aircraft info — aircraft_code, model |

-----

## 📁 Project Structure

```
sql-window-functions-airline/
│
├── README.md
├── queries/
│ ├── 01_lead_lag.sql
│ ├── 02_running_total.sql
│ ├── 03_moving_average.sql
│ ├── 04_ranking_topn.sql
│ └── 05_advanced_window.sql
├── screenshots/
│ ├── lead_lag_output.png
│ ├── running_total_output.png
│ ├── moving_average_output.png
│ ├── ranking_topn_output.png
│ └── advanced_window_output.png
└── question_bank/
└── airline_window_functions_questions.md
```

-----

## 📚 Question Categories

### 1. LAG() and LEAD() — Types 1–5

Compare revenue across flights, airports, and aircraft models using offset window functions.

|Type |Question |
|------|---------------------------------------------------------------------------------------------|
|Type 1|Display flight_id, scheduled_departure, total revenue and previous flight revenue using LAG()|
|Type 2|Display departure airport revenue and next airport revenue using LEAD() |
|Type 3|Compare current aircraft revenue with previous aircraft revenue using LAG() |
|Type 4|Display total passengers and previous passenger count using LAG() |
|Type 5|Display current flight revenue and next flight revenue within the same departure airport |

-----

### 2. Running Total — Types 6–10

Cumulative revenue and passenger metrics ordered by time, airport, or aircraft.

|Type |Question |
|-------|-----------------------------------------------------------------------|
|Type 6 |Display cumulative ticket revenue ordered by scheduled_departure |
|Type 7 |Display running total revenue separately for each departure airport |
|Type 8 |Display cumulative booking amount ordered by booking date |
|Type 9 |Display running passenger count ordered by scheduled_departure |
|Type 10|Display cumulative revenue by aircraft model ordered by highest revenue|

-----

### 3. Moving Average — Types 11–15

Rolling averages across configurable windows of flights and bookings.

|Type |Question |
|-------|-------------------------------------------------------------------------------------|
|Type 11|Display moving average revenue over the last 3 flights ordered by scheduled_departure|
|Type 12|Display moving average passenger count over the last 5 flights |
|Type 13|Display moving average revenue over the last 2 flights for each departure airport |
|Type 14|Display moving average booking amount over the last 4 bookings |
|Type 15|Display moving average ticket revenue by aircraft model |

-----

### 4. Ranking + Top-N — Types 16–20

RANK, DENSE_RANK, and top-N filtering by revenue across flights, airports, and aircraft.

|Type |Question |
|-------|----------------------------------------------------------|
|Type 16|Find top 3 highest revenue flights |
|Type 17|Find top 2 revenue flights within each departure airport |
|Type 18|Find aircraft model with the lowest total revenue |
|Type 19|Display dense rank of airports based on total revenue |
|Type 20|Find second highest revenue flight for each aircraft model|

-----

### 5. Advanced Window Functions — Types 21–25

Combining multiple window functions and calculating percentage contributions.

|Type |Question |
|-------|---------------------------------------------------------------------------------|
|Type 21|Display flight revenue, running total revenue and moving average revenue together|
|Type 22|Display current revenue, previous revenue and revenue difference for each airport|
|Type 23|Calculate percentage contribution of each aircraft model to total revenue |
|Type 24|Display cumulative revenue percentage ordered by highest revenue flights |
|Type 25|Display flights whose revenue is greater than average flight revenue |

-----

## 🧠 Key Window Function Concepts

```sql
-- Core syntax reminder
SELECT column,
FUNCTION() OVER (
PARTITION BY group_column -- For each group
ORDER BY sort_column -- Ranking / timeline / comparison metric
ROWS BETWEEN x PRECEDING -- Defines the moving window frame
AND CURRENT ROW
)
FROM table;
```

|Clause |Purpose |
|--------------|----------------------------------------------------|
|`PARTITION BY`|Resets the window for each group (e.g., per airport)|
|`ORDER BY` |Sets the ranking or timeline direction |
|`ROWS BETWEEN`|Controls moving average / running total frame |

-----

## 🛠️ Tech Stack

- **Database:** PostgreSQL
- **Platform:** Skillovilla SQL Playground
- **Query Patterns:** Single Query · Subquery · CTE

-----

## 🔗 Related Projects

|Project |Description |
|----------------------------------------------------------------------------------------------------------------|------------------------------------------------------------|
|[sql-airline-analysis](https://github.com/saisandeep-analytics/sql-airline-analysis) |Phase 1 — Joins, aggregations, RANK, CTEs, business insights|
|[sales-operations-dashboard-powerbi](https://github.com/saisandeep-analytics/sales-opeartions-dashboard-powerbi)|Power BI dashboard — sales, delivery, customer trends |
|[python-data-analytics-capstone](https://github.com/saisandeep-analytics/python-data-analytics-capstone) |Python — Pandas and NumPy data analysis |

-----

## 👤 Author

**Sai Sandeep Kuchupudi**
Data & Business Analyst | Excel · SQL · Power BI · Python | F&B Domain Expert
[LinkedIn](https://linkedin.com/in/saisandeepkuchupudi) · [GitHub](https://github.com/saisandeep-analytics)
