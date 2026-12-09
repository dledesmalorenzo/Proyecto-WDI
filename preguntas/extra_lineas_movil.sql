-- PREGUNTA EXTRA: ¿Hay países con más líneas de móvil que habitantes? (líneas por cada 100 habitantes, último dato de cada país)
-- Países con más líneas de móvil que habitantes
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 ORDER BY valor DESC;
-- Consultar los datos de Fiyi para el indicador de líneas de móvil
SELECT * FROM hechos WHERE iso3 = 'FJI' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;
-- Países con más líneas de móvil que habitantes (Fiji excluido por un salto sospechoso en 2023 y 2024)
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 AND iso3 != 'FJI' ORDER BY valor DESC;

-- Buscar el código iso3 de Hong Kong en la tabla paises, porque es la segunda con un dato mayor, para comprobar si es un salto sospechoso o no.
SELECT iso3 FROM paises WHERE nombre LIKE '%Hong Kong%';
-- Consultar los datos de Hong Kong para el indicador de líneas de móvil
SELECT * FROM hechos WHERE iso3 = 'HKG' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;
-- RESPUESTA: Sí. Sin contar Fiji, el país con más líneas de móvil por habitante es Hong Kong, con 365 líneas por cada 100 habitantes en 2024 (más de 3 líneas por persona).
-- Le siguen Montenegro (222), Sint Maarten (205), Emiratos Árabes Unidos (203) y Macao (201); el décimo, Sudáfrica, tiene 179.
-- FIJI EXCLUIDO: su valor pasa de 112 en 2022 a 361 en 2023 y a 574 en 2024, un salto de más de cinco veces en dos años que no se parece a ningún otro país. No puedo saber si es real o un error de la fuente.
-- HONG KONG SE QUEDA: sube de 266 (2018) a 365 (2024) con algún pequeño bajón (por ejemplo, de 320 en 2021 a 293 en 2022), pero sin saltos bruscos.
-- LÍMITES: el año del dato no es el mismo para todos (unos son de 2022 y otros de 2024, porque se usa el último dato de cada país); más líneas que habitantes no significa más gente con móvil, porque una persona puede tener varias líneas.
