
use test;
ALTER TABLE ORDERS
ADD COLUMN IsDeleted TINYINT(1) DEFAULT 0;

UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT *
FROM ORDERS
WHERE IsDeleted = 0
  AND Status = 'Completed';