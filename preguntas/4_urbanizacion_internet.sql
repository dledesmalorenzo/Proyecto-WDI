-- PREGUNTA 4: ¿Los países con más población urbana tienen más usuarios de internet? (año 2022)
-- Indicadores (tabla hechos, por código): SP.URB.TOTL.IN.ZS (% de población urbana) e IT.NET.USER.ZS (% de población que usa internet).
-- Se usa hechos dos veces: a = % urbano, b = % que usa internet, unidas por país y año. Se une paises para quitar agregados.
-- Consulta A: los 10 países más urbanos y qué % usa internet.
SELECT p.nombre, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- Consulta B: correlación entre las dos columnas en todos los países (CORR va de -1 a 1; cerca de 1 = cuando una sube, la otra también).
SELECT CORR(a.valor, b.valor) AS correlacion, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false;
