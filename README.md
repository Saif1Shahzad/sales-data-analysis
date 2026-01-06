# 📊 End-to-End Sales Data Analysis (EDA + SQL)

A comprehensive data analysis project demonstrating the complete analytics workflow from raw data cleaning to actionable business insights. This project analyzes global sales data spanning 2011-2014 to uncover revenue trends, identify top-performing products, evaluate regional performance, and assess the impact of discounting strategies on profitability.

---

## 🎯 Project Objectives

This analysis answers five critical business questions:

1. **How does revenue change over time?**
2. **Which products and categories drive the most revenue?**
3. **Which regions are underperforming?**
4. **Are discounts hurting profitability?**
5. **What is the average order value by region?**

---

## 📁 Project Structure

```
sales-data-analysis/
│
├── 📂 data/
│   ├── raw_sales_data.csv          # Original dataset (51,290 records)
│   └── clean_sales_data.csv        # Cleaned and processed dataset
│
├── 📂 notebook/
│   └── sales_eda.ipynb             # Jupyter notebook with full EDA
│
├── 📂 sql/
│   └── sales_analysis_queries.sql  # MySQL analytical queries
│
├── 📂 visualizations/
│   ├── revenue_over_time.png
│   ├── products_categories_revenue.png
│   ├── regional_performance.png
│   ├── discount_impact.png
│   ├── aov_by_region.png
│   └── executive_summary.png
│
├── 📂 report/
│   └── sales_insights_report.pdf   # IEEE-format insight summary
│
└── README.md
```

---

## 🛠️ Tools & Technologies

| Tool                     | Purpose                             |
| ------------------------ | ----------------------------------- |
| **Python 3.x**           | Data processing and analysis        |
| **Pandas**               | Data manipulation and cleaning      |
| **Matplotlib & Seaborn** | Data visualization                  |
| **MySQL**                | Structured querying and aggregation |
| **Jupyter Notebook**     | Interactive analysis environment    |
| **LaTeX**                | Professional report generation      |

---

## 🚀 Getting Started

### Prerequisites

```bash
# Python packages
pip install pandas numpy matplotlib seaborn scikit-learn jupyter
```

### Running the Analysis

1. **Clone the repository**

   ```bash
   git clone https://github.com/Saif1Shahzad/sales-data-analysis.git
   cd sales-data-analysis
   ```

2. **Run the Jupyter Notebook**

   ```bash
   jupyter notebook notebook/sales_eda.ipynb
   ```

3. **Set up MySQL Database**
   ```bash
   mysql -u root -p < sql/sales_analysis_queries.sql
   ```

---

## 📊 SQL Queries Included

The SQL file includes queries for:

- Monthly revenue trends
- Top 10 products by revenue
- Regional performance analysis
- Low profit product identification
- Month-over-Month (MoM) growth calculation
- Category-wise aggregations

---

## 💡 Business Recommendations

Based on the analysis:

1. **Revise Discount Policy** - Cap discounts at 10% maximum; eliminate discounts >20%
2. **Regional Intervention** - Develop improvement plans for Southeast Asia and EMEA
3. **Product Focus** - Expand Technology product lines (phones, copiers)
4. **AOV Optimization** - Implement upselling strategies in low-AOV regions

---

## 📦 Deliverables

- [x] Cleaned dataset (`clean_sales_data.csv`)
- [x] SQL query file (`sales_analysis_queries.sql`)
- [x] EDA notebook (`sales_eda.ipynb`)
- [x] Insight summary report (`sales_insights_report.pdf`)
- [x] Visualizations (6 PNG files)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/Saif1Shahzad/sales-data-analysis/issues).

---

## 📧 Contact

For questions or feedback, please reach out via GitHub issues.

---

_This project demonstrates proficiency in data cleaning, SQL querying, exploratory data analysis, and business insight generation._
