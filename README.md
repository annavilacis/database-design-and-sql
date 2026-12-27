# Database Design and Advanced SQL

Collaborative coursework from the Databases course in Telecommunications Engineering at Universitat Pompeu Fabra (UPF).

The repository combines conceptual and relational database modeling, MySQL schema implementation, complex SQL queries, data transformation and database automation.

## Projects

| Project | Key topics |
| --- | --- |
| [Tourism database design](01-tourism-database/) | Entity–relationship modeling, relational design, inheritance, 25 tables, primary and foreign keys, referential integrity and constraints |
| [Music festival database](02-music-festival-database/) | Data import, historical exchange rates, 16 SQL views, joins, aggregation, stored procedures, functions, triggers and scheduled events |
| [Advanced SQL: social media engagement](03-advanced-sql/) | Multi-table joins, subqueries, aggregate calculations and user engagement views |

## 01 — Tourism database design

The relational model represents a tourism service with travelers, workers, hotels, rooms, flights, activities, payments, refunds, loyalty cards and wishlists. The schema defines 25 tables with primary keys, foreign keys and integrity constraints. It models specialization and relationships involving users, employee roles and payment types.

### Conceptual model

[View conceptual model (PNG)](01-tourism-database/models/conceptual-model.png) · [Editable diagrams.net source](01-tourism-database/models/conceptual-model.drawio)

### Relational and physical models

[View relational model (PNG)](01-tourism-database/models/relational-model.png) · [Editable diagrams.net source](01-tourism-database/models/relational-model.drawio)

[View physical schema (PNG)](01-tourism-database/models/physical-schema.png) · [MySQL DDL script](01-tourism-database/schema.sql)

## 02 — Music festival database

This project implements analytical queries and database logic on a course-provided music festival schema. It also imports and normalizes historical exchange-rate data into a relational table.

- **Data transformation:** import a wide CSV into a staging table and transform exchange rates into date, currency and rate records.
- **Analytics:** 16 SQL views covering festivalgoers, performers, songs, performances, staff and other festival operations.
- **Automation:** procedures for employee experience and music-type assignments, triggers for assigning bartenders and security staff, a scheduled event, and currency conversion and validation routines.
- **Historical exchange rates:** the supplied course dataset contains 6,878 observations (CSV records), originally sourced from the [European Central Bank historical exchange-rate file](https://www.ecb.europa.eu/stats/eurofxref/eurofxref-hist.zip).

[Data import script](02-music-festival-database/challenge2-load-data.sql) · [SQL views](02-music-festival-database/challenge2-queries.sql) · [Database requirements](02-music-festival-database/requirements/)

## 03 — Advanced SQL

The SQL exercises use a social-media database to analyze post likes and comments, follower relationships and user engagement. The script also defines a consolidated engagement view.

[Advanced SQL queries](03-advanced-sql/social-media-engagement.sql)

## Technologies

- MySQL
- SQL (DDL, DML, DQL)
- Entity–relationship and relational modeling
- Stored procedures, functions, cursors, triggers and events
- diagrams.net (draw.io)
- CSV data import

## Running the SQL scripts

The projects refer to **different database schemas** and should be run separately in test databases, not on production systems.

The tourism DDL is provided as a standalone schema script. It does not create or select a database, and it drops existing tables with matching names, so select a new, empty test schema first.

The music festival queries and routines require the original course-provided festival schema and its records, which are not included. Some scripts reference the original group schema name and the CSV import script retains its original absolute local path. To reproduce the import, use the included CSV and configure the expected path in a working copy or environment. The requirements also depend on previously defined routines and the appropriate MySQL event/trigger permissions. The historical dataset is not a forecast of future exchange rates.

The advanced SQL exercises require the separate original social-media schema and dataset. The scripts have been preserved as provided and have not been independently executed against the original database environment.

## Academic context

These projects combine collaborative database design and SQL implementations with course-provided schemas and reference data. The original source files and diagrams have been preserved unchanged.
