-- Connect to postgres-beta (port 5433)  
-- Database: beta

-- Create content table
CREATE TABLE content (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  title TEXT NOT NULL,
  body TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Insert test data
INSERT INTO content (user_id, title, body) VALUES 
(1, 'User 1 Content', 'This is content for user 1'),
(2, 'User 2 Content', 'This is content for user 2'),
(1, 'More User 1 Content', 'Another piece of content');
