USE CashOrderDB;
GO

CREATE OR ALTER VIEW dbo.vw_Management_MonthlyDeliveredAmount_ByOffice
AS
SELECT
    s.id   AS Subvision_id,
    s.Name AS Office_name,
    s.City AS City,
    SUM(cd.Amount) AS Delivered_amount_current_month,
    COUNT(*)       AS Deliveries_count_current_month
FROM dbo.Cash_delivery cd
JOIN dbo.Cash_order co
    ON co.id = cd.Cash_order_id
JOIN dbo.Subvision s
    ON s.id = co.Subvision_id
WHERE
    co.Created_at >= DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 1)
    AND co.Created_at <  DATEADD(MONTH, 1, DATEFROMPARTS(YEAR(GETDATE()), MONTH(GETDATE()), 1))
GROUP BY
    s.id, s.Name, s.City;
GO



SELECT *
FROM dbo.vw_Management_MonthlyDeliveredAmount_ByOffice
ORDER BY Delivered_amount_current_month DESC;