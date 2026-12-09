-- PREGUNTA 3: ¿Los países con más población de 65 años o más tienen menos hijos por mujer? (año 2022)
-- Indicadores (tabla hechos, por código): SP.POP.65UP.TO.ZS (% de población de 65 años o más) y SP.DYN.TFRT.IN (hijos por mujer).
-- Se usa hechos dos veces: a = % de mayores de 65, b = hijos por mujer, unidas por país y año. Se une paises para quitar agregados.
-- Consulta A: los 10 países más envejecidos y cuántos hijos por mujer tienen.
SELECT p.nombre, a.valor AS pct_65_o_mas, b.valor AS hijos_por_mujer FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- Consulta B: correlación entre las dos columnas en todos los países (CORR va de -1 a 1; cerca de -1 = cuando una sube, la otra baja).
SELECT CORR(a.valor, b.valor) AS correlacion, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.POP.65UP.TO.ZS' AND b.codigo_indicador = 'SP.DYN.TFRT.IN' AND a.anio = 2022 AND p.es_agregado = false;
