-- Proyecto: MercadoLibre Funnel & Retention Analysis (Sprint 4)
-- Archivo:  07_cohort_definition_sample.sql
-- Objetivo: Asignar cohorte mensual (YYYY-MM) por primera fecha de registro.

SELECT
    user_id,
    MIN(signup_date) AS signup_date,
    TO_CHAR(DATE_TRUNC('month', MIN(signup_date::date)), 'YYYY-MM') AS cohort
FROM mercadolibre_retention
GROUP BY user_id
LIMIT 5;
