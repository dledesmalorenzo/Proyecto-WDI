-- Pregunta extra: ¿Hay países con más líneas de móvil que habitantes? (líneas por cada 100 habitantes,
-- último dato de cada país)

-- Verificación: compruebo que existe el código de líneas de móvil y su unidad (debe salir 1 fila: por 100
-- habitantes).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo = 'IT.CEL.SETS.P2';

-- Paso 1: busco los países con más líneas de móvil que habitantes, sin excluir ninguno.
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 ORDER BY valor DESC;
-- Paso 2: el primero (Fiji) tiene un valor muy alto, así que miro su historial.
SELECT * FROM hechos WHERE iso3 = 'FJI' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;

-- Paso 3: Hong Kong es el segundo con un dato alto y quiero comprobar si también es un salto sospechoso.
-- Primero busco su código iso3 en la tabla paises.
SELECT iso3 FROM paises WHERE nombre LIKE '%Hong Kong%';
-- Paso 4: miro el historial de Hong Kong para ver si también tiene saltos.
SELECT * FROM hechos WHERE iso3 = 'HKG' AND codigo_indicador = 'IT.CEL.SETS.P2' ORDER BY anio DESC;

-- Consulta final
-- Países con más líneas de móvil que habitantes (excluyo Fiji por un salto sospechoso en 2023 y 2024).
SELECT pais, anio, valor FROM v_ultimo_dato WHERE indicador = 'Líneas de móvil' AND valor > 100 AND iso3 != 'FJI' ORDER BY valor DESC;

-- Respuesta: Sí. Sin contar Fiji, Hong Kong tiene 365 líneas por cada 100 habitantes en 2024, más de 3 por
-- persona. Le siguen Montenegro (222), Sint Maarten (205) y Emiratos (203). Me parece curioso; lo
-- interpreto como gente con varias líneas, pero no lo puedo comprobar.
-- Fiji excluido: pasa de 112 en 2022 a 574 en 2024, un salto que no se parece a ningún otro país. No sé si
-- es real o un error de la fuente.
-- Hong Kong se queda: sube de 266 (2018) a 365 (2024) sin saltos bruscos, así que me parece creíble.
-- Límites: el año del dato no es el mismo para todos (2022 o 2024) y más líneas que habitantes no es más
-- gente con móvil.
