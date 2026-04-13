SELECT
    c.column_id,
    c.name                  AS column_name,
    t.name                  AS data_type,
    c.max_length,
    c.precision,
    c.scale,
    c.is_nullable,
    c.is_identity,
    c.is_computed
FROM sys.columns AS c
JOIN sys.types   AS t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('SalesLT.Product')
ORDER BY c.column_id;


SELECT
    COLUMN_NAME,
    ORDINAL_POSITION,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    NUMERIC_PRECISION,
    NUMERIC_SCALE,
    IS_NULLABLE,
    COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'SalesLT'
  AND TABLE_NAME   = 'Product'
ORDER BY ORDINAL_POSITION;