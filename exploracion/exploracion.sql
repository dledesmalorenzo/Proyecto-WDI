-- Este archivo sirve como ejemplo para la exploración de datos en SQL. Contiene consultas básicas para obtener información de una base de datos.
-- Consulta para obtener los primeros 10 registros de la tabla 'hechos'
SELECT * FROM hechos LIMIT 10;
-- Consulta para obtener los primeros 10 registros de la tabla 'paises'
SELECT * FROM paises LIMIT 10;
-- Consulta para obtener los primeros 10 registros de la tabla 'indicadores'
SELECT * FROM indicadores LIMIT 30;
-- Averiguar el significado de es_agregado en la tabla  'paises'
SELECT nombre, es_agregado FROM paises WHERE es_agregado = True;
-- Consulta anios para obtener los primeros 10 registros de la tabla 'anios'
SELECT * FROM anios LIMIT 10;
-- Consulto cuantos países no son agregados
SELECT COUNT(*) FROM paises WHERE es_agregado = false;
-- Consulta de cuántos indicadores hay por tema
SELECT tema, COUNT(*) AS cuantos FROM indicadores GROUP BY tema ORDER BY cuantos DESC;
--
SELECT * FROM v_ultimo_dato LIMIT 10;

SELECT nombre, tema FROM indicadores WHERE tema = 'Salud';