# IT Support Tickets Analysis
Goal: find where support time goes and how often SLA targets are met.
**Data is synthetic** (1,200 generated tickets), not from any company.

## Steps
1. SQL: open https://sqliteonline.com, import tickets.csv as table `tickets`, run analysis.sql one query at a time.
2. Excel: open tickets.csv, add a column `sla_met` = IF(F2<=G2,1,0), build a PivotTable of category by priority.
3. Power BI (Desktop, Windows): Get data > Text/CSV. Add measures:
   - Tickets = COUNTROWS(tickets)
   - SLA % = DIVIDE(COUNTROWS(FILTER(tickets, tickets[hours_to_resolve] <= tickets[sla_hours])), [Tickets])
   Visuals: 2 cards, bar chart by category, line chart by month, slicer for priority.
4. Add a screenshot of the dashboard and 3 findings in your own words below.

## Findings
(yours)
