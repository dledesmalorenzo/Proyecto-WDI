-- PREGUNTA 4: ¿Los países con más población urbana tienen más usuarios de internet? (año 2022)
-- Indicadores (tabla hechos, por código): SP.URB.TOTL.IN.ZS (% de población urbana) e IT.NET.USER.ZS (% de población que usa internet).
-- Se usa hechos dos veces: a = % urbano, b = % que usa internet, unidas por país y año. Se une paises para quitar agregados.
-- Consulta A: los 10 países más urbanos y qué % usa internet.
SELECT p.nombre, a.valor AS pct_urbana, b.valor AS pct_internet FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false ORDER BY a.valor DESC LIMIT 10;
-- Consulta B: correlación entre las dos columnas en todos los países (CORR va de -1 a 1; cerca de 1 = cuando una sube, la otra también).
SELECT CORR(a.valor, b.valor) AS correlacion, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'SP.URB.TOTL.IN.ZS' AND b.codigo_indicador = 'IT.NET.USER.ZS' AND a.anio = 2022 AND p.es_agregado = false;

-- RESPUESTA: En general, sí. En 2022 la correlación entre % de población urbana y % de usuarios de internet es de 0,70 (182 países): los países más urbanos suelen tener más gente conectada.
-- Los 10 más urbanos tienen entre el 83 % (Naoero) y el 100 % (Bahrein) de la población usando internet; Kuwait, con un 100 % urbano, llega al 99,7 %.
-- LÍMITES: un solo año (2022); entran 182 países, porque los que no tienen dato de alguno de los dos indicadores se quedan fuera.
-- Los 10 primeros son casi todos ciudades-estado o territorios muy pequeños (Hong Kong, Singapur, Macao, Mónaco, San Marino, Malta...), así que no representan a países grandes.
-- Una correlación de 0,70 es fuerte pero no perfecta, y no prueba que vivir en ciudad cause usar más internet: otros factores, como la riqueza, pueden influir en las dos cosas.
