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

1. **How serious is the delay?** I compared the payment date with the due date for paid invoices.
2. **Which vendors need attention first?** I grouped unpaid invoices by vendor and checked their count and amount.
3. **Is the delay getting better or worse?** I compared the late payment percentage month by month.
4. **Why are invoices stuck?** I grouped unpaid invoices by hold reason.
5. **How much is unpaid and overdue?** I checked which unpaid invoices have crossed their due date.
6. **Is anything paid twice or wrongly?** I looked for repeated invoices and compared the paid amount with the invoice amount.
7. **What should change next month?** I used the answers above to decide the actions.

## Tableau Analysis
In progress. The dashboard link will be added here.

## Recommendations
1. Pay high-amount overdue invoices and those due soon first.
2. Resolve queries for vendors with the most pending invoices and amount.
3. Send chasers for high-value invoices waiting for approval.

## Tools
- SQL Server (SSMS)
- Tableau

## Author
**Akash Yadav**
- LinkedIn: [your-profile-link](https://www.linkedin.com/in/your-id)
- Email: your-email@example.com
