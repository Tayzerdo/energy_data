🌍 European Energy Data Hub (EEDH)

A Unified ETL Pipeline for Power Statistics, Emissions, and Grid Infrastructure

This project implements a robust, modular data stack to extract, transform, and model multi-source energy data. By combining ENTSO-E (Physical Grid Operations) and Ember (Climate & Sustainability Metrics), this platform provides a comprehensive view of Europe’s transition to a decarbonized power sector.

🏗️ Project Architecture

The pipeline follows a modern Medallion-style Architecture powered by dbt and DuckDB:

- Extraction (Python):

ENTSO-E: Custom scrapers for Power Statistics (Parquet/XLSX).

Ember API: Automated REST API calls for high-resolution climate data.

- Storage: High-performance local storage using DuckDB and Parquet for sub-second analytical queries.

- Transformation (dbt):

  - raw: Direct source mirrors.

  - stg (Staging): Atomic cleaning (casting, renaming, handling mixed date formats).

  - int (Intermediate): Complex logic joins (e.g., merging capacity with actual production).

  - marts (Datamarts): Final Star Schema with Fact and Dimension tables for BI.

  - analyses: Ad-hoc SQL requests and Data Quality Audits.

📊 Data Catalog

1. Grid Operations (Source: ENTSO-E)

    - Generation & Flows: Actual monthly production and cross-border physical power exchanges (Imports/Exports).

    - Infrastructure: Yearly inventory of physical transmission assets (lines/circuit lengths) and generation units.

    - Generating Capacity: Maximum net output (MW) categorized by fuel technology.

2. Climate & Emissions (Source: Ember)

    - Carbon Metrics: Monthly/Yearly Carbon Intensity ($gCO_2/kWh$) and total power sector emissions ($mtCO_2$).

    - Market Demand: Monthly/Yearly electricity demand trends.

    - Sustainability: Installed capacity and generation profiles across the European power sector.

🚀 Key Transformations

    - Unified Date Logic: Harmonizing monthly snapshots from ENTSO-E with Ember's temporal resolutions.

    - Standardized Categorization: Aligning fuel types (e.g., "Fossil Gas" vs "Natural Gas") across different data providers.

    - Utilization Modeling: Joining Net Capacity with Actual Generation to calculate real-time asset efficiency.

  

<img width="1382" height="604" alt="Screenshot 2026-05-13 at 21 03 47" src="https://github.com/user-attachments/assets/6be75e88-ff57-47c6-8fa9-350e154725c4" />


