# ⚡ WattWatch: Smart City Energy Consumption Analysis

Analysis of smart city energy data using **MySQL** and an **Excel dashboard**.

## 🎯 Objectives
- 🏙️ Monitor energy consumption across city zones
- 📈 Analyze peak electricity usage
- 🔌 Track outage minutes and meter performance
- 💰 Estimate energy costs
- 📊 Visualize the results in a dashboard

## 📂 Files
| File | Contents |
|---|---|
| 🗄️ `SmartCity_SQL.sql` | Database, table and analysis queries |
| 📗 `Venya_Dashboard.xlsx` | Dataset, pivot tables and dashboard |
| ✨ `WattWatch_Animated_Dashboard.html` | Animated web dashboard |

## 🧾 Columns
`MeterID` · `Zone` · `ConsumerType` · `Date` · `EnergyConsumed_kWh` · `PeakUsage_kWh` · `OutageMinutes` · `MeterStatus` · `TariffRate`

## 🚀 How to Run
1. 🛠️ Open `SmartCity_SQL.sql` in MySQL Workbench and run the `CREATE DATABASE` and `USE` lines.
2. 📥 Export the `dataset` sheet as CSV and import it as a table named `smartcityenergy_500rows` (the name the queries use).
3. ▶️ Run the analysis queries.
4. 🌐 Open the HTML dashboard in a browser.

## 🔍 SQL Analysis
- 🗺️ Total and average consumption by zone
- 🏭 Top 5 energy consumers
- 📅 Monthly consumption trend
- 💵 Average cost per zone
- ⚠️ Faulty meters and highest outages
- ⚖️ Zone efficiency
- 🗓️ Weekday vs weekend peak usage

## 💡 Key Findings (500 records, 2025)
- ⚡ Total consumption: **2,435,481 kWh**
- 🏭 Industrial users account for about **78%** of consumption
- 🥇 **East** zone leads in both consumption and outage minutes
- 🚨 **48 of 500** meters (9.6%) are faulty
- 📉 January was the highest month and December the lowest

## 🧰 Tools
🐬 MySQL Workbench · 📗 Microsoft Excel · 🧮 SQL

## 👩‍💻 Author
Venya
