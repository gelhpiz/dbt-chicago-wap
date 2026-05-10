-- Distribución de empleados por tipo de jornada
SELECT 
    employment_type,
    COUNT(*) AS total,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM dbt_green.dim_employees), 2) AS percentage
FROM dbt_green.dim_employees
GROUP BY employment_type;