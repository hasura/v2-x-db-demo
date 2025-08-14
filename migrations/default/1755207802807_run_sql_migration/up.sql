-- Connect to the default postgres container (port exposed through docker)
-- You can use: docker exec -it <container_name> psql -U postgres -d postgres

-- Create a separate schema for 'alpha' tables to simulate separate databases
CREATE SCHEMA IF NOT EXISTS alpha;

-- Create grants table in alpha schema
CREATE TABLE alpha.grants (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  resource_type TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Insert test data
INSERT INTO alpha.grants (user_id, resource_type) VALUES 
(1, 'content'),
(2, 'content'),
(1, 'admin');

-- Create perms table (referenced in the user's setup)
CREATE TABLE alpha.perms (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  permission_type TEXT NOT NULL,
  granted_at TIMESTAMP DEFAULT NOW()
);

-- Insert test data
INSERT INTO alpha.perms (user_id, permission_type) VALUES 
(1, 'read'),
(1, 'write'),
(2, 'read');
