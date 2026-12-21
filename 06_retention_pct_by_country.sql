-- Proyecto: MercadoLibre Funnel & Retention Analysis (Sprint 4)
-- Archivo:  06_retention_pct_by_country.sql
-- Rango:    2025-01-01 a 2025-08-31
-- Objetivo: Convertir conteos acumulados a % de retención por país.

WITH base AS (
    SELECT
        country,
        COUNT(DISTINCT user_id) AS total_users,
        COUNT(DISTINCT CASE WHEN day_after_signup >= 7  AND active = 1 THEN user_id END) AS users_d7,
        COUNT(DISTINCT CASE WHEN day_after_signup >= 14 AND active = 1 THEN user_id END) AS users_d14,
        COUNT(DISTINCT CASE WHEN day_after_signup >= 21 AND active = 1 THEN user_id END) AS users_d21,
        COUNT(DISTINCT CASE WHEN day_after_signup >= 28 AND active = 1 THEN user_id END) AS users_d28
    FROM mercadolibre_retention
    WHERE activity_date BETWEEN '2025-01-01' AND '2025-08-31'
    GROUP BY country
)
SELECT
    country,
    ROUND(users_d7  * 100.0 / NULLIF(total_users, 0), 1) AS retention_d7_pct,
    ROUND(users_d14 * 100.0 / NULLIF(total_users, 0), 1) AS retention_d14_pct,
    ROUND(users_d21 * 100.0 / NULLIF(total_users, 0), 1) AS retention_d21_pct,
    ROUND(users_d28 * 100.0 / NULLIF(total_users, 0), 1) AS retention_d28_pct
FROM base
ORDER BY country;
