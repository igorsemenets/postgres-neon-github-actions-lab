# Postgres + Neon + GitHub Actions Lab

Purpose:

This repo is for practicing database schemas, migrations, GitHub Actions, and safe AI-agent persistence patterns.

## What this lab demonstrates

- Basic Postgres schema design
- Primary keys
- Foreign keys
- Relationships
- Audit fields
- Soft deletes
- JSONB for flexible agent output
- Migration files
- GitHub Actions validation
- Manual Neon migration flow

## Core idea

AI-agent systems should not be magic black boxes.

They need:

- persisted state
- audit trails
- validation
- human approval
- version-controlled schema changes
