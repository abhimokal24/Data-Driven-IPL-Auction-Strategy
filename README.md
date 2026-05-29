# IPL Auction Strategy Analysis

## Project Overview

This project focuses on building a data-driven IPL auction strategy for a new franchise using historical IPL ball-by-ball data.

The objective was to identify the best players for different roles in a cricket team by analyzing batting, bowling, all-round, and wicket-keeping performance using SQL. The results were visualized in Excel and presented as a strategic auction recommendation.

---

## Business Problem

A new IPL franchise needs to build a balanced and competitive squad during the auction.

To support decision-making, players were categorized into:

- Aggressive Batters
- Anchor Batters
- Hard-Hitters
- Economical Bowlers
- Wicket-Taking Bowlers
- All-Rounders
- Wicket-Keepers

The analysis helps identify the best available players for each role based on objective performance metrics.

---

## Tools & Technologies

- PostgreSQL
- SQL
- Microsoft Excel
- Data Visualization
- PowerPoint

---

## Dataset

IPL historical ball-by-ball and match-level data containing:

- Batting statistics
- Bowling statistics
- Match information
- Venues
- Dismissals
- Extras
- Teams

---

## Analysis Performed

### Batting Analysis

#### Aggressive Batters
Identified players with the highest strike rates.

Criteria:
- Minimum 500 balls faced
- Excluding wides

#### Anchor Batters
Identified players with the highest batting averages.

Criteria:
- Minimum 750 balls faced
- Minimum 2 seasons played

#### Hard-Hitters
Identified players scoring the highest percentage of runs through boundaries.

Criteria:
- Minimum 750 balls faced

---

### Bowling Analysis

#### Economical Bowlers
Identified bowlers with the lowest economy rates.

Criteria:
- Minimum 500 balls bowled

#### Wicket-Taking Bowlers
Identified bowlers with the best bowling strike rates.

Criteria:
- Minimum 500 balls bowled

---

### All-Rounder Analysis

Combined batting and bowling performance to identify players contributing in both departments.

Criteria:
- Minimum 500 balls faced
- Minimum 300 balls bowled

---

### Wicket-Keeper Analysis

Evaluated wicket-keepers based on:

- Batting contribution
- Catches
- Stumpings

---

## Additional Insights

Additional IPL analysis included:

- Cities hosting IPL matches
- Total boundaries and dot balls
- Team-wise boundaries scored
- Team-wise dot balls bowled
- Dismissal type distribution
- Bowlers conceding maximum extras
- Venue-wise runs scored
- Year-wise performance at Eden Gardens

---

## Key Outcomes

- Created a complete IPL auction strategy framework.
- Identified top-performing players across multiple roles.
- Demonstrated SQL-based sports analytics.
- Built visual reports and business presentation for decision-making.

---

## Project Workflow

1. Extract IPL data into PostgreSQL
2. Write SQL queries for player analysis
3. Create derived tables and metrics
4. Export results to Excel
5. Build charts and visualizations
6. Prepare strategic auction presentation
7. Recommend an ideal IPL squad

---

## Skills Demonstrated

- SQL Querying
- Data Analysis
- Sports Analytics
- Data Visualization
- Business Intelligence
- Problem Solving
- Data Storytelling

---

## Author

Abhinandan Mokal
