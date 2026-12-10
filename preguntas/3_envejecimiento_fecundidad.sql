-- Pregunta 3: ¿Los países con más población de 65 años o más tienen menos hijos por mujer? (año 2022)
-- Uso dos indicadores de la tabla hechos, por código: SP.POP.65UP.TO.ZS (% de población de 65 años o más) y
-- SP.DYN.TFRT.IN (hijos por mujer).

-- Verificación: compruebo que existen los códigos de esta pregunta y sus unidades (deben salir 3 filas).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo IN ('SP.POP.65UP.TO.ZS', 'SP.DYN.TFRT.IN', 'SP.POP.TOTL');
-- Verificación: busco el código iso3 de Mónaco sin escribir la tilde. Me sale MCO.
SELECT iso3, nombre FROM paises WHERE nombre LIKE '%naco%';

-- Comprobación: Mónaco me parece un caso atípico en los primeros resultados, así que miro su fecundidad y
-- su población a lo largo de los años, porque podría matizar mi respuesta.
SELECT iso3, codigo_indicador, anio, valor FROM hechos WHERE iso3 = 'MCO' AND codigo_indicador IN ('SP.DYN.TFRT.IN', 'SP.POP.TOTL') AND anio >= 2015 ORDER BY codigo_indicador, anio;

-- Proceso paso a paso (a = % de población de 65 años o más, b = hijos por mujer; los uno por país y año)

-- Paso 1: miro el primer indicador (% de población de 65 años o más) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'SP.POP.65UP.TO.ZS' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- Paso 2: miro el segundo indicador (hijos por mujer) en 2022, de más a menos.
SELECT iso3, anio, valor FROM hechos WHERE codigo_indicador = 'SP.DYN.TFRT.IN' AND anio = 2022 ORDER BY valor DESC LIMIT 5;
-- Paso 3: uno los dos indicadores (JOIN de hechos consigo misma, por país y año), pongo el nombre del país
-- (JOIN con paises) y quito los agregados. Veo los 10 con más % de población de 65 años o más.
SELECT p.nombre, a.valor AS pct_65_o_mas, b.valor AS hijos_por_mujer FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- Paso 4: lo mismo, pero con los 10 que tienen menos % de población de 65 años o más.
SELECT p.nombre, a.valor AS pct_65_o_mas, b.valor AS hijos_por_mujer FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor ASC LIMIT 10;

-- Consulta final: comparo dos medias; los umbrales 20 y 5 los confirmo tras ver los pasos 3 y 4.
-- Final A: calculo la media de hijos por mujer en los países con un 20 % o más de población de 65 años o
-- más, y cuántos son.
SELECT AVG(b.valor) AS media_hijos_por_mujer, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false AND a.valor >= 20;
-- Final B: calculo la media de hijos por mujer en los países con un 5 % o menos de población de 65 años o
-- más, y cuántos son.
SELECT AVG(b.valor) AS media_hijos_por_mujer, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false AND a.valor <= 5;

-- Respuesta: Sí. En 2022, los 26 países con un 20 % o más de mayores de 65 tienen una media de 1,46 hijos
-- por mujer, frente a 3,67 en los 75 países con un 5 % o menos. Me llama la atención que sea más del doble.
-- La excepción más clara es Mónaco: muy envejecido, pero con 2,11 hijos por mujer.
-- Límites: solo miro 2022, comparo medias de dos grupos y los umbrales los elegí yo. Que vayan juntos no
-- demuestra que uno cause el otro.
