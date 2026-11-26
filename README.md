# HolidayHaven – Travel Management Database (MySQL)

A relational database for **HolidayHaven**, a Sri Lankan travel agency, designed from a business case study and implemented in **MySQL**. It manages customers, travellers, staff (travel agents, tour guides, drivers), bookings, tour packages, payments, vehicles and flights.

Built for the Database Systems module, BSc (Hons) AI & Data Science, Informatics Institute of Technology.

## At a glance

- **25 tables** normalised to **Third Normal Form (3NF)**
- **26 foreign keys**, plus primary, unique, `NOT NULL` and `CHECK` constraints for data integrity
- **~480 rows** of realistic sample data
- **Specialisation hierarchies** for customers (resident / international), travellers and staff (travel agent / tour guide / driver)
- **Analytical SQL queries** using multi-table joins, aggregation, `GROUP BY`, `GROUP_CONCAT` and date filtering

## Design process

1. **Conceptual model:** an Enhanced Entity Relationship Diagram (EERD) with entities, relationships, attributes and multiplicities
2. **Logical model:** the EERD mapped to a relational schema, with M:N relationships resolved into linking tables with composite keys
3. **Normalisation:** every relation checked through 1NF, 2NF and 3NF
4. **Implementation:** tables, constraints and data created in MySQL through phpMyAdmin, then tested with queries

### Conceptual EERD

![Conceptual EERD](docs/eerd.png)

### Logical schema

![Logical relational schema](docs/logical-schema.png)

## Example queries

`queries.sql` answers two business questions:

1. **Top 5 packages by revenue** from completed trips that ended in November 2025
2. **Large December bookings** (more than 5 travellers) led by two named tour guides, showing the customer, assigned driver, vehicle and selected packages

## Run it

```bash
mysql -u root -p < holidayhaven.sql
mysql -u root -p < queries.sql
```

Or import `holidayhaven.sql` in phpMyAdmin, then run the queries in `queries.sql`.

## Files

| File | Contents |
|---|---|
| `holidayhaven.sql` | Database, tables, constraints and sample data |
| `queries.sql` | Analytical queries |
| `docs/` | Conceptual EERD and logical schema diagrams |

All customer, traveller and staff records are fictional sample data.
