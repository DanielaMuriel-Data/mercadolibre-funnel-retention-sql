-- Proyecto: MercadoLibre Funnel & Retention Analysis (Sprint 4)
-- Archivo:  02_funnel_stage_counts.sql
-- Rango:    2025-01-01 a 2025-08-31
-- Objetivo: Contar usuarios únicos por etapa del embudo mediante CTEs.


WITH first_visit AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name = 'first_visit'
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
),
select_item AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name IN ('select_item', 'select_promotion')
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
),
add_to_cart AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name = 'add_to_cart'
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
),
begin_checkout AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name = 'begin_checkout'
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
),
add_shipping_info AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name = 'add_shipping_info'
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
),
add_payment_info AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name = 'add_payment_info'
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
),
purchase AS (
    SELECT DISTINCT user_id
    FROM mercadolibre_funnel
    WHERE event_name = 'purchase'
      AND event_date BETWEEN '2025-01-01' AND '2025-08-31'
)
SELECT
    COUNT(fv.user_id)  AS usuarios_first_visit,
    COUNT(si.user_id)  AS usuarios_select_item,
    COUNT(atc.user_id) AS usuarios_add_to_cart,
    COUNT(bc.user_id)  AS usuarios_begin_checkout,
    COUNT(asp.user_id) AS usuarios_add_shipping_info,
    COUNT(ap.user_id)  AS usuarios_add_payment_info,
    COUNT(p.user_id)   AS usuarios_purchase
FROM first_visit AS fv
LEFT JOIN select_item AS si
    ON fv.user_id = si.user_id
LEFT JOIN add_to_cart AS atc
    ON si.user_id = atc.user_id
LEFT JOIN begin_checkout AS bc
    ON atc.user_id = bc.user_id
LEFT JOIN add_shipping_info AS asp
    ON bc.user_id = asp.user_id
LEFT JOIN add_payment_info AS ap
    ON asp.user_id = ap.user_id
LEFT JOIN purchase AS p
    ON ap.user_id = p.user_id;
