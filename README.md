# GPay-Analytics-PowerBI-Dashboard
# 💳 Google Pay Analysis Dashboard (Power BI & SQL)

Welcome to my **Google Pay Analysis Dashboard** project!

This end-to-end project analyzes **100,000** UPI and digital payment transactions across Google Pay using SQL and Power BI. It highlights transaction volumes, success vs. pending vs. failed rates, failure root causes, and monthly spending patterns across four core service categories: Insurance, Loans, Money Transfer, and Recharge & Bills.

## 🎯 Project Objectives
- Evaluate overall transaction performance (Success, Pending, and Failed rates).
- Analyze category-wise revenue distribution across Loans, Money Transfer, Insurance, and Recharge & Bills.
- Diagnose key technical and user-side reasons behind failed transactions.
- Track monthly trends to identify seasonal peaks and drops.
- Provide actionable business recommendations to reduce failed and pending payments.

## 📸 Dashboard Preview

### Page 1 – Home Overview
<img width="1143" height="679" alt="Gpay Home" src="https://github.com/user-attachments/assets/3853e767-f4a9-4f61-9f84-e0a911f708f6" />

### Page 2 – Insurance
<img width="1140" height="679" alt="Gpay Insurance" src="https://github.com/user-attachments/assets/3296d521-846d-4d20-959e-b216b2dcee8d" />

### Page 3 – Loans
<img width="1143" height="680" alt="Gpay Loans" src="https://github.com/user-attachments/assets/3a6cf6b5-e70a-4628-881e-b9d36e3c8938" />

### Page 4 – Money Transfer
<img width="1142" height="679" alt="Gpay Money Transfer" src="https://github.com/user-attachments/assets/4c7de2f1-b6e8-4594-8a53-fa0ba18cc7be" />

### Page 5 – Recharge & Bills
<img width="1142" height="677" alt="Gpay Recharge   Bills" src="https://github.com/user-attachments/assets/99cfca17-d8ca-4fa0-8a7a-f4dc29a39043" />


## 📂 Project Files
| File | Description |
| :--- | :--- |
| [gpay_analysis.sql](gpay_analysis.sql) | SQL script for data cleaning, profiling, and analysis |
| [GPay Home.png](GPay%20Home.png) | Overall executive summary dashboard |
| [GPay Insurance.png](GPay%20Insurance.png) | Insurance transactions and failure analysis |
| [GPay Loans.png](GPay%20Loans.png) | Loan disbursements and monthly trends |
| [GPay Money Transfer.png](GPay%20Money%20Transfer.png) | UPI & bank transfer analysis |
| [GPay Recharge & Bills.png](GPay%20Recharge%20&%20Bills.png) | Recharge & utility bill payment breakdown |

## 🔍 Key Insights
- **Total Transactions:** 100K (**66.41K** Successful, **33.59K** Pending, **16.82K** Failed).
- **Total Transaction Amount:** ₹2,706.95M.
- **Top Category by Value:** Loans represent the majority share (**₹2,093.58M / 77.34%**), followed by Money Transfer (**₹374.73M / 13.84%**), Insurance (**₹160.73M**), and Recharge & Bills (**₹77.90M / 2.88%**).
- **Top Failure Reasons:** Server Timeout, Network Error, Daily Limit Exceeded, and Operator Issue are the top drivers of payment failures.

## 💡 Business Recommendations
- Reduce **Pending Transactions (33.59K)** by optimizing bank API retry mechanisms and real-time status sync.
- Investigate **Server Timeout** and **Network Error** bottlenecks during high-traffic periods.
- Send proactive alerts before users hit their **Daily Limit Exceeded** threshold.
- Promote **Insurance** and **Recharge & Bills** services to active Loan and Money Transfer users to grow smaller segments.

## 🛠️ Tools & Technologies
- Power BI Desktop
- SQL (Data Cleaning & Analysis)
- Microsoft Excel
- Data Visualization & Business Intelligence

## ⭐ Support This Project
If you find this project helpful, please consider giving it a ⭐ **Star** on GitHub!

## 🤝 Connect With Me
**Amol Dhamane**
- [GitHub](https://github.com/amoldhamane121-ops)
- [LinkedIn](https://www.linkedin.com/in/amol-dhamane121)

Thank you for visiting my project!
