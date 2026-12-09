-- PREGUNTA 5: ¿Los países ricos tienen más superficie de bosque o menos? (año 2022)
-- Indicadores (tabla hechos, por código): AG.LND.FRST.ZS (% del territorio que es bosque) y NY.GDP.PCAP.PP.KD (PIB per cápita en PPA, poder adquisitivo).
-- Consulta A: porcentaje medio de bosque en cada grupo de ingresos (paises.grupo_ingresos), con cuántos países entran en cada grupo.
-- Es la media simple de porcentajes: no pesa el tamaño de cada país. Se quitan los agregados con es_agregado = false.
SELECT p.grupo_ingresos, AVG(h.valor) AS media_pct_bosque, COUNT(*) AS paises FROM hechos h JOIN paises p ON p.iso3 = h.iso3 WHERE h.codigo_indicador = 'AG.LND.FRST.ZS' AND h.anio = 2022 AND p.es_agregado = false GROUP BY p.grupo_ingresos ORDER BY media_pct_bosque DESC;
-- Consulta B: correlación entre el PIB per cápita (PPA) y el % de bosque en todos los países (CORR va de -1 a 1; cerca de 0 = no hay relación clara).
-- Se une hechos consigo misma: a = % de bosque, b = PIB per cápita, por país y año.
SELECT CORR(a.valor, b.valor) AS correlacion, COUNT(*) AS paises FROM hechos a JOIN hechos b ON a.iso3 = b.iso3 AND a.anio = b.anio JOIN paises p ON p.iso3 = a.iso3 WHERE a.codigo_indicador = 'AG.LND.FRST.ZS' AND b.codigo_indicador = 'NY.GDP.PCAP.PP.KD' AND a.anio = 2022 AND p.es_agregado = false;

-- RESPUESTA: No hay una relación clara. En 2022 los países de ingreso mediano alto tienen la mayor media de bosque (37,8 %), por delante de los de ingreso alto (32,4 %) y de ingreso mediano bajo (31,4 %); los de ingreso bajo tienen la menor (25,1 %).
-- La correlación entre PIB per cápita (PPA) y % de bosque es de -0,07 (196 países): prácticamente cero.
-- LÍMITES: un solo año (2022); la media simple de porcentajes no pesa el tamaño de cada país; el grupo de ingreso bajo tiene solo 25 países.
-- Que no haya relación en las medias no quiere decir que no haya diferencias entre países concretos: una media esconde los casos extremos.
-- Con estos datos no se puede decir por qué.
