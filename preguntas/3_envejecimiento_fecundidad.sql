-- PREGUNTA 3: ¿Los países con más población de 65 años o más tienen menos hijos por mujer? (año 2022)
-- Indicadores (tabla hechos, por código): SP.POP.65UP.TO.ZS (% de población de 65 años o más) y SP.DYN.TFRT.IN (hijos por mujer).

-- VERIFICACIÓN: que existen los códigos de esta pregunta y sus unidades (deben salir 3 filas).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo IN ('SP.POP.65UP.TO.ZS', 'SP.DYN.TFRT.IN', 'SP.POP.TOTL');
-- VERIFICACIÓN: el código iso3 de Mónaco (sin escribir la tilde). Resultado: MCO.
SELECT iso3, nombre FROM paises WHERE nombre LIKE '%naco%';

-- COMPROBACIÓN: Mónaco, un caso atípico en los primeros resultados: su fecundidad y su población a lo largo de los años (puede matizar la respuesta)
SELECT iso3, codigo_indicador, anio, valor FROM hechos WHERE iso3 = 'MCO' AND codigo_indicador IN ('SP.DYN.TFRT.IN', 'SP.POP.TOTL') AND anio >= 2015 ORDER BY codigo_indicador, anio;

-- PROCESO PASO A PASO (a = % de población de 65 años o más, b = hijos por mujer; se unen por país y año)

-- PASO 1: ver el primer indicador (% de población de 65 años o más) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'SP.POP.65UP.TO.ZS' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- PASO 2: ver el segundo indicador (hijos por mujer) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'SP.DYN.TFRT.IN' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- PASO 3: unir los dos indicadores (JOIN de hechos consigo misma, por país y año) y poner el nombre del país (JOIN con paises); sin agregados. Los 10 con más % de población de 65 años o más.
SELECT p.nombre, a.valor AS pct_65_o_mas, b.valor AS hijos_por_mujer FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- PASO 4: lo mismo, pero los 10 con menos % de población de 65 años o más.
SELECT p.nombre, a.valor AS pct_65_o_mas, b.valor AS hijos_por_mujer FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor ASC LIMIT 10;

-- CONSULTA FINAL (dos medias para comparar; los umbrales 20 y 5 son provisionales: se ajustan tras ver los pasos 3 y 4)
-- FINAL A: media de hijos por mujer en los países con % de población de 65 años o más de 20 o más, y cuántos son.
SELECT AVG(b.valor) AS media_hijos_por_mujer, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false AND a.valor >= 20;
-- FINAL B: media de hijos por mujer en los países con % de población de 65 años o más de 5 o menos, y cuántos son.
SELECT AVG(b.valor) AS media_hijos_por_mujer, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false AND a.valor <= 5;

-- RESPUESTA: pendiente de ejecutar los pasos y las dos medias finales.
