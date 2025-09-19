# SQL GAME: Fiftyville Mystery

A mystery-solving project using SQLite to identify a thief and their accomplice. Designed for CS50, this project demonstrates investigative SQL querying and logical reasoning.

## Problem to Solve
The CS50 Duck has been stolen! Authorities in Fiftyville have narrowed down the theft to:

- Date: July 28, 2024  
- Location: Humphrey Street  

Your goal is to determine:

1. Who the thief is.  
2. What city the thief escaped to.  
3. Who the thief’s accomplice was that helped them escape.  

All information is stored in a provided SQLite database (`fiftyville.db`).

## Getting Started
1. Download the distribution code from CS50.  
2. Open a terminal and run:  
   ```bash
   sqlite3 fiftyville.db
   ```  
3. Use `.tables` to see all available tables.  
4. Use `.schema TABLE_NAME` to inspect the columns of each table.  

## Methodology
- Investigate the `crime_scene_reports` table first to identify relevant crime reports by date and location.  
- Join related tables to track suspects, accomplices, and escape cities.  
- Log all queries and reasoning in `log.sql` using SQL comments (`--`) to explain each step.  

## Deliverables
- `log.sql`: Complete log of SQL queries with comments explaining your investigative process.  
- `answers.txt`: The final solution with the thief’s name, escape city, and accomplice’s name.  

## Testing and Submission
- Check correctness:  
  ```bash
  check50 cs50/problems/2025/x/fiftyville
  ```  
- Submit your solution:  
  ```bash
  submit50 cs50/problems/2025/x/fiftyville
  ```  

## Notes
- Focus on clarity and documentation in your SQL queries.  
- Use good SQL style and indentation for readability (see [sqlstyle.guide](https://sqlstyle.guide/)).  
- The process of investigation is as important as the final answer.
