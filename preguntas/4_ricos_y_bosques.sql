-- Pregunta 4: ¿Los países ricos tienen más superficie de bosque o menos? (año 2022)
-- Uso el indicador AG.LND.FRST.ZS (% del territorio que es bosque), de la tabla hechos y por código. Mido
-- la riqueza con el grupo de ingresos de la tabla paises.

-- Verificación: compruebo que existe el código de esta pregunta y su unidad (debe salir 1 fila).
SELECT codigo, nombre, unidad FROM indicadores WHERE codigo = 'AG.LND.FRST.ZS';

-- Consulta final
-- Consulta A: calculo el porcentaje medio de bosque en cada grupo de ingresos (paises.grupo_ingresos) y
-- cuántos países entran en cada grupo.
-- Es la media simple de porcentajes, así que no pesa el tamaño de cada país. Quito los agregados con
-- es_agregado = false.
SELECT p.grupo_ingresos, AVG(h.valor) AS media_pct_bosque, COUNT(*) AS paises FROM hechos h JOIN paises p ON p.iso3 = h.iso3 WHERE h.codigo_indicador = 'AG.LND.FRST.ZS' AND h.anio = 2022 AND p.es_agregado = false GROUP BY p.grupo_ingresos ORDER BY media_pct_bosque DESC;

-- Respuesta: No. En 2022 los países de ingreso mediano alto tienen la mayor media de bosque (37,8 %), por
-- delante de los de ingreso alto (32,4 %), y los de ingreso bajo la menor (25,1 %). Me sorprende que los
-- más ricos no sean los que más bosque tienen.
-- Límites: solo miro 2022, la media simple no pesa el tamaño de cada país y no puedo decir por qué.
