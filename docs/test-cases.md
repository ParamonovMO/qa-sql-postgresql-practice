# Example database test cases

| ID | Scenario | SQL / action | Expected result |
|---|---|---|---|
| DB-001 | Verify customers table is created | `SELECT * FROM customers;` | Query executes; 5 seed rows are returned |
| DB-002 | Verify customer email uniqueness | Insert a second customer with an existing email | Insert is rejected by the unique constraint |
| DB-003 | Verify product price validation | Insert a product with `price = 0` | Insert is rejected by the CHECK constraint |
| DB-004 | Verify stock cannot be negative | Insert a product with `in_stock = -1` | Insert is rejected by the CHECK constraint |
| DB-005 | Verify order requires an existing customer | Insert an order with an unknown `customer_id` | Insert is rejected by the foreign key |
| DB-006 | Verify order item quantity validation | Insert an order item with `quantity = 0` | Insert is rejected by the CHECK constraint |
| DB-007 | Verify INNER JOIN result | Run query 1 in `04_joins.sql` | Each returned order has the correct customer name |
| DB-008 | Verify customers without orders | Run query 3 in `04_joins.sql` | Customers with no matching order are returned |
| DB-009 | Verify order total | Run check 5 in `05_qa_checks.sql` | No rows are returned for consistent totals |

## Notes for QA

- Validate both positive and negative scenarios.
- Check not only that a query executes, but also that its result is correct.
- Confirm constraints at the database level (unique, foreign key, NOT NULL, CHECK).
- Agree with the expected business rules before treating an empty order or an unused product as a defect.
