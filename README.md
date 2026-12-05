# Tata 1mg Operational & Business Analytics (SQL Project)


## Executive Summary
This project provides an end-to-end SQL analysis of Tata 1mg's operational, sales, and customer lifecycle data (`tata1mg_db`). Using MySQL, this repository evaluates monthly performance KPIs, regional demand, express delivery bottlenecks, seasonal category growth, lab collection efficiency, customer retention risks, and payment cancellations.

---

## Database Schema Overview
The analysis connects across core relational tables within `tata1mg_db`:
* `orders` & `order_items`: Order timestamps, delivery timestamps, order status, payment modes, quantities, and pricing.
* `customers` & `cities`: Customer demographics, acquisition channels, city mappings, and regional segments.
* `products`: Medication categories (e.g., Fever & Cold, Diabetes).
* `lab_tests` & `lab_bookings`: Diagnostic test catalogs and home sample collection statuses.

---

## Business Questions & Key Findings

| Questions | Business Focus | Key Analytical Finding |
| :--- | :--- | :--- |
| **Q1** | **October 2026 KPI Snapshot** | Tracked total orders, successfully delivered volume, net revenue, and Average Order Value (AOV) for October 2026. |
| **Q2** | **Top 10 Cities by Order Volume** | Ranked top-performing cities and calculated their percentage share of total company orders. |
| **Q3 & Q4** | **Express Delivery SLA Compliance** | Evaluated the percentage of express orders exceeding the 60-minute delivery threshold across express cities. **Pune** emerged as the primary bottleneck rather than a nationwide issue. |
| **Q5** | **Seasonal YoY Category Growth** | Compared **Fever & Cold** revenue across regions for Sept–Oct 2026 vs. Sept–Oct 2025 to measure year-over-year regional growth. |
| **Q6** | **Pune Express Hourly Latency** | Identified **1:00 AM (midnight)** as the peak delay window in Pune, reaching an average delivery time of **60 minutes** due to low late-night rider availability. |
| **Q7** | **Acquisition Channel Value** | Found that the **Corporate** acquisition channel generates customers with the highest Average Order Value (AOV). |
| **Q8** | **Lab Collection Drop-offs** | Identified **Malaria Antigen** tests as having the highest rate of missed or rescheduled home collections at **16.27%**. |
| **Q9** | **Chronic Care Churn Risk** | Isolated repeat **Diabetes** medication buyers (3+ historical orders) who did not place an order in October 2026. |
| **Q10** | **Payment Mode Cancellations** | Compared cancellation volumes across payment types: **UPI/Card accounted for 947 cancellations**, outnumbering **COD (277 cancellations)**. |

---

## Key Inferences

* **Localized Logistics Bottleneck:** Express delivery delays exceeding 60 minutes are heavily concentrated in **Pune**, specifically peaking during the **1:00 AM** window. This indicates a localized late-night rider shortage rather than a systemic supply chain failure.
* **High-Value B2B/Corporate Segment:** Customers acquired through the **Corporate** channel consistently place larger basket sizes, making them the most lucrative segment per transaction.
* **Diagnostic Fulfillment Friction:** Urgent diagnostic tests like **Malaria Antigen** experience a **16.27%** miss/reschedule rate, suggesting scheduling friction or patient unavailability during acute illness windows.
* **Chronic Patient Retention Gap:** Several loyal **Diabetes** customers (3+ past purchases) lapsed in October 2026, representing an immediate churn risk in recurring prescription revenue.
* **Prepaid Cancellation Dominance:** Digital payment methods (**UPI and Card**) see more than triple the raw cancellation count compared to **Cash on Delivery (COD)**, pointing toward potential checkout friction, accidental orders, or post-payment stockouts.

---

## Actionable Recommendations

1. **Optimize Late-Night Fleet Allocation in Pune:**
   * Introduce surge incentives or dedicated night-shift rider rosters in Pune around the **12:00 AM – 2:00 AM** window to bring express delivery times well below the 60-minute SLA.
2. **Scale Corporate Partnerships:**
   * Expand B2B corporate wellness tie-ups and targeted onboarding campaigns to capture more high-AOV corporate customers.
3. **Streamline Urgent Lab Bookings:**
   * Implement automated SMS/WhatsApp slot confirmations and dynamic phlebotomist routing for high-priority tests like **Malaria Antigen** to reduce the 16.27% miss/reschedule rate.
4. **Launch Automated Refill Nudges for Diabetes Patients:**
   * Trigger personalized refill reminders, subscription discounts, and app notifications for the identified cohort of lapsed 3+ order Diabetes customers to recover recurring revenue.
5. **Audit Prepaid Order Cancellation Drivers:**
   * Investigate why **UPI and Card** orders experience high cancellation volumes (947 orders)—focusing on instant inventory sync to prevent out-of-stock cancellations and adding a brief order-confirmation buffer before dispatch.

---

## SQL Techniques Demonstrated
* **Common Table Expressions (CTEs):** Multi-step data transformations for YoY regional comparisons and SLA breach calculations.
* **Date & Time Manipulation:** `TIMESTAMPDIFF()`, `HOUR()`, and date range filtering for cohort and hourly latency analysis.
* **Conditional Aggregations:** `CASE WHEN` statements inside `SUM()` and `AVG()` for status segmentation and KPI calculation.
* **Subqueries & Filtering:** `NOT IN` subqueries and `HAVING` clauses for behavioral churn segmentation.
* **Multi-Table Joins:** Complex `JOIN` operations across 4–5 normalized tables.

---

## Repository Structure & Usage
* `tata1mg_db.sql`: Database schema and data population script.
* `Tata1mg.sql`: Complete SQL script containing all 10 analytical queries and inline findings.

**How to Run:**
1. Clone this repository to your local machine.
2. Execute `tata1mg_db.sql` in MySQL Workbench to initialize the database.
3. Run `Tata1mg.sql` to reproduce the KPIs and analytical outputs.
