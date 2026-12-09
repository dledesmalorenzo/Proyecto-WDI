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
