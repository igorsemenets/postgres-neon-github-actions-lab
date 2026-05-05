INSERT INTO agents (name, purpose)
VALUES
  ('iac-agent', 'Writes and validates infrastructure changes'),
  ('review-agent', 'Reviews agent-generated changes before human approval')
ON CONFLICT (name) DO NOTHING;
