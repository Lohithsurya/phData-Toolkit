SELECT
  JSON_VALUE(Details, '$.priority') AS Priority,
  JSON_QUERY(Details, '$.items')    AS Items
FROM dbo.Tickets;