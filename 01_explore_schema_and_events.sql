-- Proyecto: MercadoLibre Funnel & Retention Analysis (Sprint 4)
-- Archivo:  01_explore_schema_and_events.sql
-- Objetivo: Explorar esquemas iniciales y validar eventos únicos del embudo.

-- 1. Primeros 5 registros de mercadolibre_funnel (revisión de columnas y tipos)
SELECT *
FROM mercadolibre_funnel
LIMIT 5;

-- 2. Primeros 5 registros de mercadolibre_retention (revisión de columnas y tipos)
SELECT *
FROM mercadolibre_retention
LIMIT 5;

-- 3. Eventos únicos del embudo ordenados alfabéticamente
SELECT DISTINCT event_name
FROM mercadolibre_funnel
ORDER BY event_name;
