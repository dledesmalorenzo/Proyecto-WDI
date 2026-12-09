-- PREGUNTA 4: ¿Los países con más población urbana tienen más usuarios de internet? (año 2022)
-- Indicadores (tabla hechos, por código): SP.URB.TOTL.IN.ZS (% de población urbana) e IT.NET.USER.ZS (% de población que usa internet).

-- VERIFICACIÓN: que existen los códigos de esta pregunta y sus unidades (deben salir 2 filas).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo IN ('SP.URB.TOTL.IN.ZS', 'IT.NET.USER.ZS');

-- PROCESO PASO A PASO (a = % de población urbana, b = % que usa internet; se unen por país y año)

-- PASO 1: ver el primer indicador (% de población urbana) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- PASO 2: ver el segundo indicador (% que usa internet) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'IT.NET.USER.ZS' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- PASO 3: unir los dos indicadores (JOIN de hechos consigo misma, por país y año) y poner el nombre del país (JOIN con paises); sin agregados. Los 10 con más % de población urbana.
SELECT p.nombre, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- PASO 4: lo mismo, pero los 10 con menos % de población urbana.
SELECT p.nombre, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor ASC LIMIT 10;

-- CONSULTA FINAL (dos medias para comparar; los umbrales 80 y 30 son provisionales: se ajustan tras ver los pasos 3 y 4)
-- FINAL A: media de % que usa internet en los países con % de población urbana de 80 o más, y cuántos son.
SELECT AVG(b.valor) AS media_pct_internet, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false AND a.valor >= 80;
-- FINAL B: media de % que usa internet en los países con % de población urbana de 30 o menos, y cuántos son.
SELECT AVG(b.valor) AS media_pct_internet, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false AND a.valor <= 30;

-- RESPUESTA: pendiente de ejecutar los pasos y las dos medias finales.
