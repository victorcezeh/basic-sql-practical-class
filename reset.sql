-- Reset the practice schema while connected to the university database.
-- This removes all tables and data inside academic, but leaves university intact.
DROP SCHEMA IF EXISTS academic CASCADE;
