--SELECT POSITION('ON' in 'RONAN');
--2

SELECT
    POSITION('ON' IN 'RONAN') AS pos_on,                                   -- 2
    SUBSTRING('RONAN' FROM 1 FOR POSITION('ON' IN 'RONAN') - 1) AS before_on, -- 'R'
    SUBSTRING('RONAN' FROM POSITION('ON' IN 'RONAN')) AS from_on,           -- 'ONAN'
    SUBSTRING('RONAN' FROM POSITION('ON' IN 'RONAN') + 2) AS after_on;      -- 'AN'
