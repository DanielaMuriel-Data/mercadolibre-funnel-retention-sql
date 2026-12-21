-- Proyecto: MercadoLibre Funnel & Retention Analysis (Sprint 4)
-- Archivo:  05_retention_counts_by_country.sql
-- Rango:    2025-01-01 a 2025-08-31
-- Objetivo: Contar usuarios activos acumulados por país (D7, D14, D21, D28).

SELECT
    country,
    COUNT(DISTINCT CASE WHEN active = 1 AND day_after_signup >= 7  THEN user_id END) AS users_d7,
    COUNT(DISTINCT CASE WHEN active = 1 AND day_after_signup >= 14 THEN user_id END) AS users_d14,
    COUNT(DISTINCT CASE WHEN active = 1 AND day_after_signup >= 21 THEN user_id END) AS users_d21,
    COUNT(DISTINCT CASE WHEN active = 1 AND day_after_signup >= 28 THEN user_id END) AS users_d28
FROM mercadolibre_retention
WHERE activity_date BETWEEN '2025-01-01' AND '2025-08-31'
GROUP BY country
ORDER BY country;
