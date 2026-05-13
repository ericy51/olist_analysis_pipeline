---
name: dbt-sources
description: >
  Generates dbt sources.yml files. Use when the user asks to create or update
  a sources.yml, add a new source table, document a raw or staging source,
  or add tests to source columns.
---

# dbt Sources YAML Generator

## Overview

Generate well-structured `sources.yml` files following project conventions:
built-in dbt tests only, descriptions on key columns, consistent formatting.

## File Structure

Always produce a valid `sources.yml` with this top-level shape:

```yaml
version: 2

sources:
  - name: <source_name>
    database: <database>        # include only if different from the default
    schema: <schema_name>
    description: >
      <One or two sentences describing the source system and data origin.>
    tables:
      - name: <table_name>
        description: >
          <What this table contains and how it is loaded or updated.>
        columns:
          - name: <column_name>
            description: <What this column represents.>
            tests:
              - <test_name>
```

## Tests

Use **built-in dbt tests only**. Never reference dbt-utils, dbt-expectations, or
any package tests unless the user explicitly asks.

| Test | When to apply |
|------|---------------|
| `unique` | Primary keys and any column that must be unique |
| `not_null` | Primary keys and required columns |
| `accepted_values` | Status, type, or flag columns with a known value set |
| `relationships` | Foreign keys when the referenced source is also defined |

Apply `unique` and `not_null` together on every primary key column by default.

## Column Documentation Standard

Document **key columns only** — not every column. Key columns are:

- Primary keys
- Foreign keys
- Timestamps (loaded_at, created_at, updated_at)
- Status, type, or flag columns that drive business logic
- Columns the user explicitly mentions

Omit descriptions for generic or self-explanatory columns (e.g. a `name` column
in a customers table does not need a description). Leave undocumented columns
out of the YAML entirely rather than adding placeholder text.

## Formatting Rules

- Use 2-space indentation throughout
- Use `>` block scalar for multi-line descriptions, single quotes for one-liners
- Keep `version: 2` at the top of every file
- Group tables alphabetically within a source block
- Do not add comments or placeholders — only emit fields that have real values

## Workflow

1. **Ask for what you need** — if the user hasn't provided table/column names,
   ask before generating. Do not invent column names.
2. **Infer the schema** from context (model names, file paths, or conversation).
3. **Apply tests conservatively** — only add tests you are confident are correct.
   If unsure whether a column is a primary key or nullable, ask.
4. **Output the full file** — always emit a complete, copy-paste-ready `sources.yml`.
5. **Explain your choices** briefly after the YAML — which columns you treated as
   keys, which tests you applied and why, and any assumptions you made.

## Example Output

```yaml
version: 2

sources:
  - name: stripe
    schema: stripe
    description: >
      Raw Stripe payment data loaded nightly via Fivetran. Contains events,
      charges, customers, and subscription records.
    tables:
      - name: charges
        description: >
          One row per Stripe charge. Includes successful, failed, and refunded
          charges. Loaded incrementally; historical records are not updated.
        columns:
          - name: id
            description: Unique Stripe charge identifier.
            tests:
              - unique
              - not_null
          - name: customer_id
            description: Foreign key to the customers table.
            tests:
              - not_null
              - relationships:
                  to: source('stripe', 'customers')
                  field: id
          - name: status
            description: Charge outcome status from Stripe.
            tests:
              - accepted_values:
                  values: ['succeeded', 'pending', 'failed']
          - name: created
            description: UTC timestamp when the charge was created in Stripe.
            tests:
              - not_null
```
