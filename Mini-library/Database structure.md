# Mini Library — Data Analytics Project

## Project Overview & Goals
A relational PostgreSQL database built to track library operations and power an end-to-end data analytics workflow (data quality auditing, SQL cleaning, KPI analysis, and BI dashboards).

**Main Operational Goals:**
- **Inventory Tracking:** Manage the book catalog and total physical stock (`total_quantity`).
- **Circulation Control:** Log book checkouts (`Given_at`) and returns (`Accepted_at`) linked to each reader's unique `Badge_of_reader`.
- **Reader Registration:** Register library members and record their onboarding timestamps.

## Database Structure (Relational Model)
*(Primary Keys in **bold**, Foreign Keys in *italics*)*

1. **`Readers`** (**ID**, `Badge_of_reader` [UNIQUE], `Name_of_reader`, `Registered_at`)
2. **`Books`** (**ID_Book**, `Book_name`, `total_quantity`)
3. **`Book_logs`** (**Event_id**, *ID_Book*, *Badge_of_reader*, `Given_at`, `Accepted_at`)

> **Design Note:** Available stock (`available_quantity`) is calculated dynamically via a SQL `VIEW` (`book_availability`) rather than stored as a static column, preventing update anomalies when books are checked out or returned.

