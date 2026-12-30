-- SC2207 group coursework (2026), SDAE Team 4.
-- Reconstructed from the team report for portfolio review; not solely authored by one member.
-- Dialect: SQL Server T-SQL.

-- Q5: low-stock allocation rule from the report. Run after sample_data.sql.
GO
CREATE      TRIGGER dbo.LOW_STOCK_RULE
  ON dbo.PROCEDURE_CONSUMES_PART
  AFTER INSERT
  AS
  BEGIN
  -- part 2
       IF EXISTS (
           SELECT 1
           FROM inserted i
           JOIN dbo.PARTS p            ON p.PART_CODE = i.PART_CODE
           JOIN dbo.SERVICETICKET st ON st.TICKETID = i.TICKETID
           WHERE p.CURRENT_QTY < p.MIN_REORDER * 0.20

                AND NOT EXISTS (SELECT 1 FROM dbo.CORPORATE c
                                  WHERE c.CLIENTID = st.CLIENTID)
                AND NOT EXISTS (SELECT 1 FROM dbo.WARRANTYCLAIM w
                                  WHERE w.REWORK_TICKETID = i.TICKETID
                                   AND w.REVIEW_STATUS <> 'Rejected')
       )
       BEGIN
              ROLLBACK TRANSACTION;
              THROW 50005, 'Blocked: part stock is below 20 percent of its minimum reorder level and is reserved for corporate or warranty jobs.', 1;
       END;
       UPDATE p
       SET p.CURRENT_QTY = p.CURRENT_QTY - x.TOTAL_QTY
       FROM dbo.PARTS p
       JOIN (SELECT PART_CODE, SUM(QUANTITY) AS TOTAL_QTY
                  FROM inserted
                 GROUP BY PART_CODE) x
           ON x.PART_CODE = p.PART_CODE;
  END;
GO
