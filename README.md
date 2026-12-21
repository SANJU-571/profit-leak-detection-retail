# Profit Leak Detection: Retail Analytics for a Canadian Chain

**End-to-end analysis of ~680K orders from MapleMart, a simulated 40-store Canadian retailer, to find where the business is losing profit and what to do about it.**

`SQL` · `PostgreSQL` · `Excel` · `Power BI` · `Statistics` · `Data Cleaning`

> 🚧 **Status: In progress.** Target completion: January 22, 2027

---

## 📌 The Business Problem

MapleMart sells groceries, household goods, electronics, apparel and seasonal products across 40 stores in 9 Canadian provinces, in-store and online. Sales are growing, but growth doesn't guarantee profit.

**Key question:** *Where is MapleMart losing profit, and which actions would recover the most money?*

Supporting questions:
1. Which promotions drive profitable growth, and which ones lose money?
2. How do pricing changes affect sales volume and revenue?
3. Which products and categories cost the most in returns, and why?
4. Which customers stay loyal, which ones leave, and what makes the difference?
5. Are any stores or regions underperforming, and since when?

---

## 🔑 Key Findings

*Coming soon. Each finding will include the evidence, the dollar impact and a recommendation.*

| # | Finding | Estimated impact | Recommendation |
|---|---|---|---|
| 1 | _TBD_ | _TBD_ | _TBD_ |
| 2 | _TBD_ | _TBD_ | _TBD_ |
| 3 | _TBD_ | _TBD_ | _TBD_ |

---

## 📊 Dashboard

*Screenshots of the Power BI dashboard will be added here.*

---

## 🗂️ Dataset

| Table | Rows | Description |
|---|---|---|
| stores | 40 | Store locations, type and size |
| products | 362 | Products with price and cost |
| customers | ~47K | Loyalty program members |
| calendar | 731 | Dates, Canadian holidays, fiscal periods |
| promotions | 509 | Promotional campaigns and discounts |
| orders | ~679K | Shopping trips (in-store and online) |
| order_items | ~1.9M | Products in each basket |
| returns | ~15.8K | Returned items and reasons |

**Period:** January 2024 – December 2025 · **Currency:** CAD

Full column definitions are in the [data dictionary](data/README.md).

> **About the data:** MapleMart is a fictional retailer. The dataset is synthetic, generated with a Python script (built with AI assistance) to simulate realistic Canadian retail operations, including deliberate data-quality issues. All data cleaning, SQL, analysis, modeling, dashboards and recommendations in this repository are my own work.

---

## 🛠️ Approach

| Phase | What I did | Tools | Status |
|---|---|---|---|
| 1. Setup & load | Designed the database schema and loaded the raw data | PostgreSQL | ⏳ |
| 2. Data cleaning | Profiled every table, fixed quality issues, logged each decision | SQL | ⏳ |
| 3. Analysis | Sales trends, cohort retention, promotion profitability, returns, regional performance | SQL | ⏳ |
| 4. Validation | Tested whether findings are statistically significant | Statistics | ⏳ |
| 5. Profit model | Quantified each finding in dollars with what-if scenarios | Excel | ⏳ |
| 6. Dashboard | Built an executive and operations dashboard | Power BI | ⏳ |
| 7. Recommendations | Wrote an executive memo with prioritized actions | Writing | ⏳ |

---

## 📁 Repository Structure

```
├── data/
│   └── README.md          # Data dictionary (raw CSVs not stored in repo)
├── sql/                   # SQL scripts, numbered in run order
├── excel/                 # Profit and scenario model
├── powerbi/               # Dashboard file and screenshots
├── docs/                  # Cleaning log, requirements, executive memo
└── README.md
```

---

## 🧹 Data Quality

*A full log of issues found and how each was handled is in [docs/cleaning_log.md](docs/cleaning_log.md).*

---

## 💡 What I Learned

*Coming soon.*

---

## 👤 About Me

**[Your Name]**: aspiring Data / Business Analyst based in Toronto, with hands-on retail experience.

[LinkedIn](#) · [Email](#)
