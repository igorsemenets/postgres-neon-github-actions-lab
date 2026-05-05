# Postgres Fundamentals

## Database

A database stores organized data.

## Schema

A schema is a namespace inside a database.

## Table

A table stores records of the same type.

Examples:

- agents
- agent_runs
- agent_events

## Row

A row is one record in a table.

## Column

A column is one field on a row.

## Primary Key

A primary key uniquely identifies a row.

Example:

agents.id

## Foreign Key

A foreign key connects one table to another table.

Example:

agent_runs.agent_id references agents.id

## Relationship

A relationship describes how tables connect.

Example:

One agent can have many agent runs.

## Migration

A migration is a version-controlled database change.

Example:

migrations/001_init.sql

Migrations should be reviewed and committed like code.
