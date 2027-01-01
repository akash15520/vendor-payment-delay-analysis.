# Vendor Payment Delay Analysis

## Problem
Vendors are being paid late. This project finds how serious the delay is, why it happens and what to change.

## Data
Three tables:

| Table | Columns |
|---|---|
| invoices | invoice_id, invoice_number, vendor_id, invoice_date, due_date, amount, status, hold_reason |
| vendors | vendor_id, vendor_name, category, payment_terms_days |
| payments | payment_id, invoice_id, payment_date, amount_paid |

## Files
- [Invoice data](Invoice%20data)
- [Business Queries](Business%20Queries)
- [SQL Query and explanation](SQL%20Query%20and%20explanation.sql)
- [SQL output](SQL%20output.pdf)

## Approach
I broke the problem into seven simple questions.

"Payments are late" is too big to solve in one go, so I split it into seven questions.

1. **How serious is the delay?** I checked which paid invoices were paid after their due date.
2. **Which vendors need attention first?** I looked at who has the most unpaid invoices and money.
3. **Is it getting better or worse?** I compared the share of late payments month by month.
4. **Why are invoices stuck?** I grouped the unpaid ones by hold reason.
5. **How much is overdue?** I picked out unpaid invoices that have crossed their due date.
6. **Did we pay anything twice or wrongly?** I looked for repeated invoices and compared what was paid with what was billed.
7. **What should change next month?** I used the answers above to decide.

## Tableau dashboard
I built a dashboard ![Dashboard analysis](dashboard%20analysis.png) so the manager can see the problem on one screen.

Business summary: total invoices, vendors, total, amount paid and unpaid
Late %: Percentage of paid invoices that were paid late
Monthly trend: Whether late payments are increasing or decreasing
Hold reasons: why unpaid invoices are being held
Top vendors The 10 vendors with the highest unpaid amount

## Recommendations
1. Pay high-amount overdue invoices and those due soon first.
2. Resolve queries for vendors with the most pending invoices and amount.
3. Send chasers for high-value invoices waiting for approval.

## Tools
- SQL Server (SSMS)
- Tableau

## Author
**Akash Yadav**
- LinkedIn: https://www.linkedin.com/in/akash155/
- Email: akash75520@gmail.com
- (https://public.tableau.com/app/profile/akash.yadav5762/viz/Vendorpaymentdelayanalysis/Dashboard1)
