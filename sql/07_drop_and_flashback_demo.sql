-- =====================================================================
-- 07 - Dropping and recovering a table (demo)
-- Requires the Oracle recycle bin to be enabled (default).
-- =====================================================================

DROP TABLE Feedback_clienti CASCADE CONSTRAINTS;

FLASHBACK TABLE Feedback_clienti TO BEFORE DROP;
