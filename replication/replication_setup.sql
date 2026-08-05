-- Create a replication role for streaming replication
CREATE ROLE replicator WITH REPLICATION
    LOGIN
    PASSWORD 'rppass';
