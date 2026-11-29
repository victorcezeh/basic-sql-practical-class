-- LESSON 8: Change the design of a table after it has been created.
-- BEFORE YOU RUN: run the tables lesson. Run this file once, from top to bottom.
-- These commands change table structure (not the student rows).

-- Add a new optional column. Existing students will have no phone value yet,
-- so that column displays NULL. EXPECT: PostgreSQL says ALTER TABLE.
ALTER TABLE academic.students ADD COLUMN phone_number VARCHAR(20);

-- Rename the column. The data in the column stays, but its name changes.
ALTER TABLE academic.students RENAME COLUMN phone_number TO contact_number;

-- This optional command deletes the column and any values in it permanently.
-- It is commented out to protect beginners from accidental data loss.
-- To practice, remove the comment marks and run just this line when instructed.
-- ALTER TABLE academic.students DROP COLUMN contact_number;
