# MapleMart Retail Dataset: Data Dictionary

> **Simulated data.** MapleMart is a fictional Canadian retailer. Every store, product, brand, customer and number in this dataset is invented. It does not contain, and is not based on, any real company's internal data.

## Overview

| Item | Detail |
|---|---|
| Business | MapleMart, a fictional Canadian general-merchandise and grocery retailer |
| Period | January 1, 2024 to December 31, 2025 (2 calendar years) |
| Stores | 40 stores in 9 provinces |
| Currency | Canadian dollars (CAD) |
| Fiscal year | February to January. A fiscal year is named for the calendar year it **ends** in (Feb 2024 to Jan 2025 = FY2025). |
| Scale note | The transactions are a **sample** of store activity, so dollar totals are smaller than a real chain of this size would report. Treat the trends and ratios as meaningful, not the absolute totals. |

## Files

| File | Rows (approx.) | One row = |
|---|---|---|
| `stores.csv` | 40 | one store |
| `products.csv` | 363 | one product |
| `customers.csv` | 47,150 | one loyalty member |
| `calendar.csv` | 731 | one day |
| `promotions.csv` | 509 | one product on one promotion |
| `orders.csv` | 679,000 | one shopping trip (one checkout) |
| `order_items.csv` | 1.9 million | one product line in a basket |
| `returns.csv` | 15,800 | one returned item |

`order_items.csv` has more rows than Excel can open (about 1,048,576 max). Load it into a database (PostgreSQL) and query it with SQL.

## How the tables connect

```
stores ──< orders >── customers
             │
             └──< order_items >── products
                      │   └── promotions (via promo_id)
                      └──< returns
calendar joins to orders on the order date
```
(`──<` means "one to many". For example, one store has many orders.)

---

## stores.csv
| Column | Type | Description |
|---|---|---|
| store_id | text | Unique store ID (S001–S040). **Primary key.** |
| store_name | text | Store name |
| city | text | City |
| province | text | Province, as a two-letter code (ON, QC, BC, AB, MB, SK, NS, NB, NL) |
| region | text | Ontario, Quebec, British Columbia, Prairies (AB/MB/SK) or Atlantic (NS/NB/NL) |
| store_type | text | `Supercentre` (full grocery) or `Discount Store` (limited fresh food) |
| square_feet | integer | Store size |
| open_date | date | Date the store opened (YYYY-MM-DD) |

## products.csv
| Column | Type | Description |
|---|---|---|
| product_id | text | Unique product ID. **Primary key.** |
| product_name | text | Brand plus item name |
| brand | text | Brand name (all brands are fictional) |
| brand_type | text | `Private Label` (MapleMart's own brands) or `National Brand` |
| department | text | Grocery, Household, Health & Beauty, Electronics, Apparel, Home, Toys, Seasonal |
| category | text | Sub-group within the department |
| regular_price | number | Shelf price in CAD before any promotion, as of January 2024 (some prices change later; see `order_items.unit_price`) |
| unit_cost | number | What MapleMart pays the supplier per unit, in CAD |
| launch_date | date | Date the product was first listed |

## customers.csv
| Column | Type | Description |
|---|---|---|
| customer_id | text | Unique loyalty member ID. **Primary key.** |
| signup_date | date | Date the member joined the loyalty program |
| home_store_id | text | The member's usual store → `stores.store_id` |
| province | text | Member's province (should match the province codes in `stores`) |
| age_band | text | 18-24, 25-34, 35-44, 45-54, 55-64, 65+ |

## calendar.csv
| Column | Type | Description |
|---|---|---|
| date | date | Calendar date. **Primary key.** |
| year, quarter, month, month_name | | Calendar parts |
| week_of_year | integer | ISO week number |
| day_of_month | integer | 1–31 |
| day_of_week | integer | 1 = Monday … 7 = Sunday |
| day_name | text | Monday … Sunday |
| is_weekend | boolean | True for Saturday and Sunday |
| is_holiday | boolean | True for Canadian statutory and common holidays |
| holiday_name | text | Name of the holiday (blank otherwise) |
| fiscal_year | integer | MapleMart fiscal year (Feb–Jan, named by the year it ends) |
| fiscal_quarter | integer | 1–4 within the fiscal year (Q1 = Feb–Apr) |

## promotions.csv
| Column | Type | Description |
|---|---|---|
| promo_id | text | Unique promotion ID. **Primary key.** |
| promo_name | text | Campaign name (Weekly Flyer, Black Friday, Boxing Day, Back to School, Summer BBQ) |
| product_id | text | Product on promotion → `products.product_id` |
| start_date, end_date | date | First and last day of the promotion (inclusive) |
| discount_pct | number | Discount as a decimal (0.25 = 25% off) |

## orders.csv
| Column | Type | Description |
|---|---|---|
| order_id | text | Unique order ID. **Primary key.** |
| order_datetime | datetime | Date and time of the purchase (YYYY-MM-DD HH:MM:SS) |
| store_id | text | Store where the purchase happened or which fulfilled the online order → `stores.store_id` |
| customer_id | text | Loyalty member → `customers.customer_id`. **Blank = shopper not in the loyalty program** (normal). |
| channel | text | `In-Store`, `Online - Pickup` or `Online - Delivery` |
| payment_method | text | Debit, Credit, Cash, Mobile Wallet, Gift Card |

## order_items.csv
| Column | Type | Description |
|---|---|---|
| order_item_id | integer | Unique line ID. **Primary key.** |
| order_id | text | → `orders.order_id` |
| product_id | text | → `products.product_id` |
| quantity | integer | Units bought |
| unit_price | number | Shelf price per unit on that day, before discount |
| discount_amount | number | Total promotional discount on this line, in CAD |
| promo_id | text | Promotion applied → `promotions.promo_id` (blank if none) |

**Useful formulas**
- Gross sales = `unit_price × quantity`
- Net sales (revenue) = `unit_price × quantity − discount_amount`
- Cost of goods = `products.unit_cost × quantity`
- Gross profit = net sales − cost of goods
- Gross margin % = gross profit ÷ net sales

## returns.csv
| Column | Type | Description |
|---|---|---|
| return_id | text | Unique return ID. **Primary key.** |
| order_item_id | integer | The line that was returned → `order_items.order_item_id` |
| return_date | date | Date the item was returned |
| quantity_returned | integer | Units returned |
| return_reason | text | Reason given at the returns desk |
| refund_amount | number | Amount refunded in CAD |

---

## ⚠️ A note on data quality

Like real company data, this dataset is **not perfectly clean**. Before you analyze anything, profile each table and look for problems such as duplicates, missing values, inconsistent text, impossible values and dates that don't make sense. Write down every issue you find and how you handled it. That cleaning log is part of your portfolio.
