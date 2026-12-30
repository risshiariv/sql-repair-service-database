-- SC2207 group coursework (2026), SDAE Team 4.
-- Reconstructed from the team report for portfolio review; not solely authored by one member.
-- Dialect: SQL Server T-SQL.

-- Q1: Repair procedures under three billable hours by station and device category
SELECT R.STATIONID, W.STATION_TYPE,
           M.DEVICE_CATEGORY, COUNT(*) AS JOB_COUNT
  FROM REPAIRPROCEDURE R, WORKSTATION W,
         DEVICE D, MASTERCATALOG M
  WHERE R.STATIONID = W.STATIONID
   AND R.SERIALID = D.SERIALID
   AND D.CATALOGID = M.CATALOGID
   AND (
         SELECT SUM(S.ACTUAL_BILLABLE_HOURS)
         FROM WORKSESSION S
         WHERE S.TICKETID = R.TICKETID
            AND S.SERIALID = R.SERIALID
            AND S.PROCEDURE_NO = R.PROCEDURE_NO
   ) < 3.00
  GROUP BY R.STATIONID, W.STATION_TYPE, M.DEVICE_CATEGORY
  ORDER BY R.STATIONID, M.DEVICE_CATEGORY;

-- Q2: Revenue by device category
SELECT
     mc.DEVICE_CATEGORY AS DeviceCategory,
     ISNULL(SUM(l.LaborFees), 0) AS TotalLaborFees,
     ISNULL(SUM(p.PartsRevenue), 0) AS TotalSparePartsRevenue,
     ISNULL(SUM(l.LaborFees), 0) + ISNULL(SUM(p.PartsRevenue), 0) AS TotalRevenue
  FROM MASTERCATALOG mc
  LEFT JOIN DEVICE d
     ON mc.CATALOGID = d.CATALOGID
  LEFT JOIN SERVICEITEM si
     ON d.SERIALID = si.SERIALID
     AND si.CURRENT_STATUS = 'Completed'
  LEFT JOIN (
     SELECT ws.TICKETID, ws.SERIALID,
             SUM(ws.ACTUAL_BILLABLE_HOURS *
                 t.HOURLY_LABOR_BILLING_RATE) AS LaborFees
     FROM WORKSESSION ws, TECHNICIAN t
     WHERE ws.TECHNICIANID = t.EMPLOYEEID
     GROUP BY ws.TICKETID, ws.SERIALID
  ) AS l
     ON si.TICKETID = l.TICKETID
     AND si.SERIALID = l.SERIALID
  LEFT JOIN (
     SELECT TICKETID, SERIALID,

             SUM(QUANTITY * LOCKEDIN_PRICE) AS PartsRevenue
     FROM PROCEDURE_CONSUMES_PART
     GROUP BY TICKETID, SERIALID
  ) AS p
     ON si.TICKETID = p.TICKETID
     AND si.SERIALID = p.SERIALID
  GROUP BY mc.DEVICE_CATEGORY
  ORDER BY mc.DEVICE_CATEGORY;

-- Q3: Warranty claims associated with technician-specialisation mismatch
SELECT c.CLIENTID,
           c.NAME                AS CUSTOMER_NAME,
           mc.MANUFACTURER_NAME AS DEVICE_MANUFACTURER,
           COUNT(*)              AS TOTAL_WARRANTY_CLAIMS
  FROM WARRANTYCLAIM wc
  JOIN SERVICETICKET st ON st.TICKETID = wc.TICKETID
  JOIN CLIENT c              ON c.CLIENTID = st.CLIENTID
  JOIN SERVICEITEM si        ON si.TICKETID = wc.TICKETID
  JOIN DEVICE d              ON d.SERIALID = si.SERIALID
  JOIN MASTERCATALOG mc ON mc.CATALOGID = d.CATALOGID
  WHERE EXISTS (
         SELECT 1
         FROM WORKSESSION ws
         JOIN REPAIRPROCEDURE rp ON rp.TICKETID = ws.TICKETID
                                 AND rp.SERIALID = ws.SERIALID
                                 AND rp.PROCEDURE_NO = ws.PROCEDURE_NO
         JOIN TECHNICIAN t        ON t.EMPLOYEEID = ws.TECHNICIANID
         WHERE ws.TICKETID = si.TICKETID
          AND ws.SERIALID = si.SERIALID
          AND t.PRIMARY_SPECIALISATION <> rp.TYPE_OF_PROCEDURE
  )
  GROUP BY c.CLIENTID, c.NAME, mc.MANUFACTURER_NAME
  ORDER BY c.NAME, mc.MANUFACTURER_NAME;

-- Q4: Liquid-damage warranty claims and requested payouts
SELECT c.NAME,
           c.EMAIL,
           COUNT(*)                     AS TOTAL_CLAIMS,
           SUM(w.REQUESTED_PAYOUT)      AS TOTAL_PAYOUT_REQUESTED
  FROM WARRANTYCLAIM w
  JOIN SERVICETICKET st ON st.TICKETID = w.TICKETID
  JOIN CLIENT c ON c.CLIENTID     = st.CLIENTID
  WHERE EXISTS (
         SELECT 1
         FROM DIAGNOSTICASSESSMENT da
         WHERE da.TICKETID = w.TICKETID
          AND (da.LIQUID_DAMAGE_STATUS = 'Tripped' OR da.ERROR_CODE = 'Liquid Damage')
  )
  GROUP BY c.CLIENTID, c.NAME, c.EMAIL
  ORDER BY TOTAL_PAYOUT_REQUESTED DESC;

-- Q6: Customers with more than three work orders per category per month
WITH WorkOrderDevices AS (
         SELECT DISTINCT
            st.CLIENTID,
            mc.DEVICE_CATEGORY,
            YEAR(st.DATETIME_RECEIVED) AS ORDER_YEAR,
            MONTH(st.DATETIME_RECEIVED) AS ORDER_MONTH,
            st.TICKETID,
            si.SERIALID
         FROM dbo.SERVICETICKET AS st, dbo.SERVICEITEM AS si,
             dbo.DEVICE AS d, dbo.MASTERCATALOG AS mc
         WHERE st.TICKETID = si.TICKETID
          AND si.SERIALID = d.SERIALID
          AND d.CATALOGID = mc.CATALOGID
  ), QualifyingGroups AS (
         SELECT CLIENTID, DEVICE_CATEGORY, ORDER_YEAR, ORDER_MONTH,
                COUNT(DISTINCT TICKETID) AS WORK_ORDER_COUNT
         FROM WorkOrderDevices
         GROUP BY CLIENTID, DEVICE_CATEGORY, ORDER_YEAR, ORDER_MONTH
         HAVING COUNT(DISTINCT TICKETID) > 3
  ), DistinctDevices AS (
         SELECT DISTINCT CLIENTID, DEVICE_CATEGORY, ORDER_YEAR, ORDER_MONTH, SERIALID
         FROM WorkOrderDevices
  )
  SELECT
         c.NAME AS CUSTOMER_NAME,
         c.EMAIL,
         q.DEVICE_CATEGORY,
         q.ORDER_YEAR,
         q.ORDER_MONTH,
         q.WORK_ORDER_COUNT,
         d.SERIALID
  FROM QualifyingGroups AS q, dbo.CLIENT AS c, DistinctDevices AS d
  WHERE c.CLIENTID = q.CLIENTID
   AND d.CLIENTID = q.CLIENTID
   AND d.DEVICE_CATEGORY = q.DEVICE_CATEGORY
   AND d.ORDER_YEAR = q.ORDER_YEAR

   AND d.ORDER_MONTH = q.ORDER_MONTH
  ORDER BY c.NAME, q.ORDER_YEAR, q.ORDER_MONTH, q.DEVICE_CATEGORY,
            c.CLIENTID, d.SERIALID;
