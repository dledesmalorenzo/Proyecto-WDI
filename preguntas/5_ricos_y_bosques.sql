-- PREGUNTA 5: ¿Los países ricos tienen más superficie de bosque o menos? (año 2022)
-- Indicador (tabla hechos, por código): AG.LND.FRST.ZS (% del territorio que es bosque). La riqueza se mide con el grupo de ingresos de la tabla paises.

-- VERIFICACIÓN: que existen los códigos de esta pregunta y sus unidades (debe salir 1 fila).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo = 'AG.LND.FRST.ZS';

-- CONSULTA FINAL
-- Consulta A: porcentaje medio de bosque en cada grupo de ingresos (paises.grupo_ingresos), con cuántos países entran en cada grupo.
-- Es la media simple de porcentajes: no pesa el tamaño de cada país. Se quitan los agregados con es_agregado = false.
SELECT p.grupo_ingresos, AVG(h.valor) AS media_pct_bosque, COUNT(*) AS paises FROM hechos h JOIN paises p ON p.iso3 = h.iso3 WHERE h.codigo_indicador = 'AG.LND.FRST.ZS' AND h.anio = 2022 AND p.es_agregado = false GROUP BY p.grupo_ingresos ORDER BY media_pct_bosque DESC;

-- RESPUESTA: No sube de forma ordenada con la riqueza. En 2022 los países de ingreso mediano alto tienen la mayor media de bosque (37,8 %), por delante de los de ingreso alto (32,4 %) y de ingreso mediano bajo (31,4 %); los de ingreso bajo tienen la menor (25,1 %).
-- LÍMITES: un solo año (2022); la media simple de porcentajes no pesa el tamaño de cada país; el grupo de ingreso bajo tiene solo 25 países.
-- Que no haya relación en las medias no quiere decir que no haya diferencias entre países concretos: una media esconde los casos extremos.
-- Con estos datos no se puede decir por qué.
