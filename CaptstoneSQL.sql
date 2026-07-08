SELECT COUNT(*) AS Total_Customer_Encounters
FROM marketing_campaign;


SELECT 'Wines' AS Product, SUM(MntWines) AS Total_Purchased
FROM marketing_campaign

UNION ALL

SELECT 'Fruits', SUM(MntFruits)
FROM marketing_campaign

UNION ALL

SELECT 'Meat Products', SUM(MntMeatProducts)
FROM marketing_campaign

UNION ALL

SELECT 'Fish Products', SUM(MntFishProducts)
FROM marketing_campaign

UNION ALL

SELECT 'Sweet Products', SUM(MntSweetProducts)
FROM marketing_campaign

UNION ALL

SELECT 'Gold Products', SUM(MntGoldProds)
FROM marketing_campaign

ORDER BY Total_Purchased DESC
LIMIT 10;


SELECT Response,
       COUNT(*) AS Response_Count
FROM marketing_campaign
GROUP BY Response;


SELECT Education,
       COUNT(*) AS Customer_Count
FROM marketing_campaign
GROUP BY Education
ORDER BY Customer_Count DESC;


SELECT AVG(CAST(Income AS DECIMAL(10,2))) AS Avg_Income
FROM marketing_campaign
WHERE Response = 1;


SELECT
    SUM(AcceptedCmp1) AS Campaign1,
    SUM(AcceptedCmp2) AS Campaign2,
    SUM(AcceptedCmp3) AS Campaign3,
    SUM(AcceptedCmp4) AS Campaign4,
    SUM(AcceptedCmp5) AS Campaign5
FROM marketing_campaign;


SELECT Response,
       COUNT(*) AS Customer_Count
FROM marketing_campaign
GROUP BY Response;

SELECT
    AVG(Kidhome) AS Avg_Children,
    AVG(Teenhome) AS Avg_Teenagers
FROM marketing_campaign;


ALTER TABLE marketing_campaign
ADD COLUMN Age INT;


UPDATE marketing_campaign
SET Age = YEAR(CURDATE()) - CAST(Year_Birth AS UNSIGNED);


SELECT Year_Birth, Age
FROM marketing_campaign
LIMIT 10;

SELECT Year_Birth, Age
FROM marketing_campaign
LIMIT 10;


SELECT
    ROUND(AVG(CAST(Kidhome AS DECIMAL(10,2))), 2) AS Avg_Children,
    ROUND(AVG(CAST(Teenhome AS DECIMAL(10,2))), 2) AS Avg_Teenagers
FROM marketing_campaign;


SELECT Year_Birth, Age


SHOW COLUMNS FROM marketing_campaign LIKE 'Age';


SET SQL_SAFE_UPDATES = 0;
UPDATE marketing_campaign
SET Age = YEAR(CURDATE()) - CAST(Year_Birth AS UNSIGNED);
SET SQL_SAFE_UPDATES = 1;
FROM marketing_campaign
LIMIT 10;









SET SQL_SAFE_UPDATES = 0;

UPDATE marketing_campaign
SET Age = YEAR(CURDATE()) - CAST(Year_Birth AS UNSIGNED);

SET SQL_SAFE_UPDATES = 1;


SELECT Year_Birth, Age
FROM marketing_campaign
LIMIT 10




ALTER TABLE marketing_campaign
ADD COLUMN Age_Group VARCHAR(10);




SET SQL_SAFE_UPDATES = 0;

UPDATE marketing_campaign
SET Age_Group =
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END;
SET SQL_SAFE_UPDATES = 1;

SELECT Age, Age_Group
FROM marketing_campaign
LIMIT 10;



SELECT
    Age_Group,
    ROUND(AVG(CAST(NumWebVisitsMonth AS DECIMAL(10,2))), 2) AS Avg_Visits_Per_Month
FROM marketing_campaign
GROUP BY Age_Group
ORDER BY Age_Group;



SELECT COUNT(*) FROM marketing_campaign;
SHOW COLUMNS FROM marketing_campaign LIKE 'Dt_Customer_Date';
SHOW COLUMNS FROM marketing_campaign LIKE 'Age';
SHOW COLUMNS FROM marketing_campaign LIKE 'Age_Group';