-- Este archivo sirve como ejemplo para la exploración de datos en SQL. Contiene consultas básicas para obtener información de una base de datos.

-- 1. ESTRUCTURA: primeras filas de cada tabla y vista
-- Consulta para obtener los primeros 10 registros de la tabla 'hechos'
SELECT * FROM hechos LIMIT 10;
-- Consulta para obtener los primeros 10 registros de la tabla 'paises'
SELECT * FROM paises LIMIT 10;
-- Consulta para obtener los primeros 10 registros de la tabla 'indicadores'
SELECT * FROM indicadores LIMIT 30;
-- Consulta anios para obtener los primeros 10 registros de la tabla 'anios'
SELECT * FROM anios LIMIT 10;
-- Ver las 10 primeras filas de la vista v_ultimo_dato
SELECT * FROM v_ultimo_dato LIMIT 10;

-- 2. PAÍSES Y AGREGADOS
-- Averiguar el significado de es_agregado en la tabla  'paises'
SELECT nombre, es_agregado FROM paises WHERE es_agregado = True;
-- Consulto cuantos países no son agregados
SELECT COUNT(*) FROM paises WHERE es_agregado = false;

-- 3. INDICADORES Y TEMAS
-- Consulta de cuántos indicadores hay por tema
SELECT tema, COUNT(*) AS cuantos FROM indicadores GROUP BY tema ORDER BY cuantos DESC;
-- Ver los nombres y el tema de los indicadores del tema Salud
SELECT nombre, tema FROM indicadores WHERE tema = 'Salud';
-- Buscar el nombre exacto del indicador de líneas de móvil
SELECT nombre FROM indicadores WHERE nombre LIKE '%móvil%';

-- 4. PREGUNTA EXTRA: líneas de móvil por encima de 100 por cada 100 habitantes
-- Países con más líneas de móvil que habitantes
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 ORDER BY valor DESC;
-- Consultar los datos de Fiyi para el indicador de líneas de móvil
SELECT * FROM hechos WHERE iso3 = 'FJI' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;
-- Países con más líneas de móvil que habitantes (Fiji excluido por un salto sospechoso en 2023 y 2024)
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 AND iso3 != 'FJI' ORDER BY valor DESC;

-- Buscar el código iso3 de Hong Kong en la tabla paises
SELECT iso3 FROM paises WHERE nombre LIKE '%Hong Kong%';
-- PENDIENTE: esta consulta da error porque indicadores no tiene columna iso3; el historial de Hong Kong está en hechos
SELECT codigo_indicador FROM indicadores WHERE iso3 = 'HKG';
-- Consultar los datos de Hong Kong para el indicador de líneas de móvil
SELECT * FROM hechos WHERE iso3 = 'HKG' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;