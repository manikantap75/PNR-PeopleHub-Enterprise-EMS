-- ====================================================================
-- PNR IT SOLUTIONS - PEOPLEHUB ENTERPRISE EMPLOYEE MANAGEMENT SYSTEM
-- File: 01-Database/00_master_install.sql
-- Description: Master Cleanup & All-in-One Execution Guide
-- Run this in APEX SQL Workshop -> SQL Scripts
-- ====================================================================

-- 1. DROP EXISTING PNR OBJECTS IN REVERSE DEPENDENCY ORDER (SAFE RE-RUN)
BEGIN
    FOR t IN (
        SELECT table_name FROM user_tables 
        WHERE table_name LIKE 'PNR_%' 
        ORDER BY table_name DESC
    ) LOOP
        BEGIN
            EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS PURGE';
        EXCEPTION WHEN OTHERS THEN NULL;
        END;
    END LOOP;
END;
/

PROMPT >>> Database cleaned up. Now run scripts 01 through 07 in order:
PROMPT 1. 01_core_schema.sql
PROMPT 2. 02_operations_schema.sql
PROMPT 3. 03_lifecycle_control_schema.sql
PROMPT 4. 04_business_logic_packages.sql
PROMPT 5. 05_views_and_triggers.sql
PROMPT 6. 06_synthetic_seed_data.sql
PROMPT 7. 07_ords_rest_apis.sql
PROMPT >>> All 30 tables, packages, views and seed records will be initialized!
