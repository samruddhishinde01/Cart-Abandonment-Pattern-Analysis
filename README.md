#  Cart Abandonment Pattern Analysis

An end-to-end Data Analytics project focused on identifying customer drop-off patterns during the online shopping checkout process. This project analyzes customer sessions, checkout events, payment failures, and revenue at risk to uncover actionable insights and improve checkout conversion.

##  Project Overview

The **Cart Abandonment Pattern Analysis** project uses Excel, Python, MySQL, and Power BI to understand why customers abandon their shopping carts before completing a purchase.

The main objective is to identify where customers drop off most during checkout and provide data-driven recommendations to improve the customer purchase experience.

##  Tech Stack

The project was developed using the following tools and technologies:

- **Excel** – Dataset exploration and initial data handling.
- **Python** – Data cleaning, feature engineering, and Exploratory Data Analysis (EDA) using Pandas, NumPy, and Matplotlib.
- **MySQL** – Data storage, querying, and business analysis using SQL.
- **Power BI** – Interactive dashboard development and data visualization.


##  Data Source

**Source:** Synthetic e-commerce dataset prepared for this project.

The dataset contains two tables:

**1. Customer Sessions**
- 15,000 customer sessions
- 17 original columns, with additional engineered features
- Includes customer details, cart value, discounts, payment methods, purchase status, and abandonment reasons.

**2. Checkout Events**
- 60,000 checkout event records
- Tracks customer activity across different checkout stages.
- Includes session ID, event time, checkout step, and step status.

##  Business Problem

**"Where in the checkout flow are customers dropping off most, and what should the product team fix first?"**

Online businesses lose potential revenue when customers leave without completing their purchases. Understanding checkout drop-offs, payment issues, and customer behaviour can help businesses identify improvement opportunities.

##  Project Objectives

- Analyze customer cart abandonment patterns.
- Identify the checkout stages with the highest customer drop-offs.
- Understand abandonment trends across devices and customer types.
- Analyze product categories and cart value behaviour.
- Investigate payment failures and coupon usage.
- Evaluate potential revenue loss.
- Provide actionable business recommendations.

##  Dashboard Highlights

The Power BI dashboard contains three interactive pages.

### 1. Checkout Funnel Analysis

- Total Sessions
- Purchased Sessions
- Abandoned Sessions
- Abandonment Rate
- Checkout Funnel Analysis
- Customer Drop-off by Checkout Step
- Top 5 Cart Abandonment Reasons

### 2. Customer & Product Behaviour

- Device-wise Abandonment Rate
- Customer Type-wise Abandonment
- Product Category-wise Abandonment
- Cart Value vs Abandonment Rate
- Abandonment by Time of Day

### 3. Payment & Revenue Analysis

- Total Cart Value
- Potential Revenue at Risk
- Average Abandoned Cart Value
- Payment Method-wise Failure Rate
- Coupon Status vs Purchase Status
- Shipping Cost vs Abandonment Rate
- Revenue at Risk by Product Category

##  Key Business Insights

- **High Cart Abandonment:** 73.17% of customer sessions ended without a purchase.
- **Purchase Completion:** Only 4,025 sessions resulted in completed purchases.
- **Revenue at Risk:** Approximately ₹10.06 lakh in potential revenue was at risk.
- **Payment Issues:** Payment failures require further investigation.
- **Checkout Experience:** Checkout drop-off patterns highlight opportunities to simplify the purchase process.

##  Business Recommendations

- Simplify the checkout process to reduce customer drop-offs.
- Improve payment success rates by investigating payment failures.
- Optimize shipping charges to reduce checkout abandonment.
- Provide personalized discounts and offers to encourage purchase completion.

##  Dashboard Screenshots

### Page 1 – Checkout Funnel Analysis

![Checkout Funnel Analysis](Dashboard_Screenshot/page1_Checkout_Funnel.png)

### Page 2 – Customer & Product Behaviour

![Customer & Product Behaviour](Dashboard_Screenshot/page2_Customer_Product_Behaviour.png)

### Page 3 – Payment & Revenue Analysis

![Payment & Revenue Analysis](Dashboard_Screenshot/page3_Payment_Revenue.png)

##  Project Workflow

Excel → Python → MySQL → Power BI

1. Data Loading and Understanding
2. Data Cleaning and Validation
3. Feature Engineering
4. Exploratory Data Analysis
5. SQL-Based Business Analysis
6. Power BI Dashboard Development
7. Insights and Business Recommendations



⭐ If you find this project interesting, feel free to explore the repository!
