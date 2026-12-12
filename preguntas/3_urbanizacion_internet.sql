-- Pregunta 3: ¿Los países con más población urbana tienen más usuarios de internet? (año 2022)
-- Uso dos indicadores de la tabla hechos, por código: SP.URB.TOTL.IN.ZS (% de población urbana) e
-- IT.NET.USER.ZS (% de población que usa internet).

-- Verificación: compruebo que existen los códigos de esta pregunta y sus unidades (deben salir 2 filas).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo IN ('SP.URB.TOTL.IN.ZS', 'IT.NET.USER.ZS');

-- Proceso paso a paso (a = % de población urbana, b = % que usa internet; los uno por país y año)

-- Paso 1: miro el primer indicador (% de población urbana) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- Paso 2: miro el segundo indicador (% que usa internet) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'IT.NET.USER.ZS' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- Paso 3: uno los dos indicadores (JOIN de hechos consigo misma, por país y año), pongo el nombre del país
-- (JOIN con paises) y quito los agregados. Veo los 10 con más % de población urbana.
SELECT p.nombre, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- Paso 4: lo mismo, pero con los 10 que tienen menos % de población urbana.
SELECT p.nombre, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor ASC LIMIT 10;

-- Consulta final: comparo dos medias; los umbrales 80 y 30 los confirmo tras ver los pasos 3 y 4.
-- Final A: calculo la media de % que usa internet en los países con un 80 % o más de población urbana, y
-- cuántos son.
SELECT AVG(b.valor) AS media_pct_internet, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false AND a.valor >= 80;
-- Final B: calculo la media de % que usa internet en los países con un 30 % o menos de población urbana, y
-- cuántos son.
SELECT AVG(b.valor) AS media_pct_internet, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false AND a.valor <= 30;

-- Para el gráfico de Power BI: saco todos los países con su región, sin límite (deben salir 182 filas).
SELECT p.nombre, p.region, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY p.nombre;

-- Respuesta: Sí. En 2022, los 45 países con un 80 % o más de población urbana tienen una media del 91,6 %
-- de usuarios de internet, frente al 38,0 % de los 20 países con un 30 % o menos. Me llama la atención lo
-- cerca que van los dos datos en los extremos. La excepción más clara es Liechtenstein: solo un 14,7 %
-- urbana, pero un 97,9 % de internet.
-- Límites: solo miro 2022 y países con los dos datos, muchos de los más urbanos son territorios pequeños y
-- los umbrales los elegí yo. Que vayan juntos no demuestra causa.
