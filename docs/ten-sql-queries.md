# 10 SQL Queries Every Backend Engineer Should Know

## 1. Read rows

SELECT * FROM agents;

## 2. Read specific columns

SELECT id, name, purpose FROM agents;

## 3. Filter rows

SELECT * FROM agent_runs
WHERE status = 'failed';

## 4. Sort and limit

SELECT * FROM agent_runs
ORDER BY created_at DESC
LIMIT 10;

## 5. Insert data

INSERT INTO agents (name, purpose)
VALUES ('iac-agent', 'Writes and validates infrastructure changes');

## 6. Update data

UPDATE agent_runs
SET status = 'completed', updated_at = now()
WHERE id = 'replace-with-real-id';

## 7. Soft delete

UPDATE agents
SET deleted_at = now()
WHERE id = 'replace-with-real-id';

## 8. Join related tables

SELECT
  agent_runs.id,
  agents.name,
  agent_runs.goal,
  agent_runs.status
FROM agent_runs
JOIN agents
  ON agent_runs.agent_id = agents.id;

## 9. Count grouped data

SELECT status, count(*)
FROM agent_runs
GROUP BY status;

## 10. Recent activity by day

SELECT
  date_trunc('day', created_at) AS day,
  count(*) AS total_runs
FROM agent_runs
WHERE created_at >= now() - interval '7 days'
GROUP BY day
ORDER BY day;
