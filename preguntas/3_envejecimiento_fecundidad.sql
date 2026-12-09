-- PREGUNTA 3: ¿Los países con más población de 65 años o más tienen menos hijos por mujer? (año 2022)
-- Indicadores (tabla hechos, por código): SP.POP.65UP.TO.ZS (% de población de 65 años o más) y SP.DYN.TFRT.IN (hijos por mujer).
-- Se usa hechos dos veces: a = % de mayores de 65, b = hijos por mujer, unidas por país y año. Se une paises para quitar agregados.
-- Consulta A: los 10 países más envejecidos y cuántos hijos por mujer tienen.
SELECT p.nombre, a.valor AS pct_65_o_mas, b.valor AS hijos_por_mujer FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- Consulta B: correlación entre las dos columnas en todos los países (CORR va de -1 a 1; cerca de -1 = cuando una sube, la otra baja).
SELECT CORR(a.valor, b.valor) AS correlacion, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false;

-- RESPUESTA: En general, sí. En 2022 la correlación entre % de población de 65 años o más y hijos por mujer es de -0,68 (217 países): cuanto más envejecido está un país, menos hijos por mujer tiene de media.
-- Entre los 10 más envejecidos, 9 tienen menos de 1,6 hijos por mujer; Puerto Rico es el más bajo, con 0,91, y Japón tiene un 29,4 % de mayores de 65 y 1,26 hijos por mujer.
-- La excepción es Mónaco: es el más envejecido (37,1 %) y aun así tiene 2,11 hijos por mujer.
-- LÍMITES: un solo año (2022); una correlación de -0,68 es fuerte pero no perfecta; Mónaco es un territorio muy pequeño y puede distorsionar.
-- Que los dos datos vayan en sentido contrario no prueba que uno cause el otro.
