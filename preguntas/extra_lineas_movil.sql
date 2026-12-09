-- PREGUNTA EXTRA: líneas de móvil por encima de 100 por cada 100 habitantes
-- Países con más líneas de móvil que habitantes
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 ORDER BY valor DESC;
-- Consultar los datos de Fiyi para el indicador de líneas de móvil
SELECT * FROM hechos WHERE iso3 = 'FJI' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;
-- Países con más líneas de móvil que habitantes (Fiji excluido por un salto sospechoso en 2023 y 2024)
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 AND iso3 != 'FJI' ORDER BY valor DESC;

-- Buscar el código iso3 de Hong Kong en la tabla paises
SELECT iso3 FROM paises WHERE nombre LIKE '%Hong Kong%';
-- Consultar los datos de Hong Kong para el indicador de líneas de móvil
SELECT * FROM hechos WHERE iso3 = 'HKG' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;