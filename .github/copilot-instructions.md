
# Repository Instructions

## 1. SQL Development Language
- Use T-SQL for all SQL Server and Azure SQL database development.
- Use SQL Server-compatible syntax.
- Avoid PostgreSQL, MySQL, and Oracle-specific syntax.
- Use schema-qualified object names, such as dbo.Employees.

## 2. SQL Server Naming Conventions
- Use PascalCase for table and column names.
- Use descriptive names for stored procedures and functions.
- Prefix stored procedures with an appropriate action, such as Get, Insert, Update, or Delete.
- Use PK_TableName for primary key constraints.
- Use FK_ChildTable_ParentTable for foreign key constraints.
- Use IX_TableName_ColumnName for nonclustered indexes.
- Use descriptive variable and parameter names.

## 3. Reusable Database Operations
- Use stored procedures for reusable database operations.
- Use parameterized inputs instead of hardcoded values.
- Use views for reusable relational query logic when appropriate.
- Avoid unnecessary duplication of SQL logic.
- Use CREATE OR ALTER for supported database objects.

## 4. Error Handling and Data Integrity
- Use TRY...CATCH for operations that require runtime error handling.
- Use THROW to propagate errors.
- Use transactions when multiple database operations must succeed or fail together.
- Roll back active transactions when an error occurs.
- Validate inputs and handle NULL values appropriately.
- Consider duplicate records and malformed JSON during data ingestion.

## 5. Query Performance
- Retrieve only required columns instead of using SELECT *.
- Use appropriate indexes for frequently filtered and joined columns.
- Avoid unnecessary functions on indexed columns in WHERE clauses.
- Prefer SARGable predicates.
- Review execution plans when investigating performance issues.
- Consider data volume, cardinality, and index selectivity before recommending indexes.
- Avoid recommending indexes without explaining their performance and maintenance trade-offs.
