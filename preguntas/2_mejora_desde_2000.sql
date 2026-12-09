-- PREGUNTA 2: ¿Qué país ha ganado más años de esperanza de vida entre 2000 y 2022?
-- Indicador: esperanza de vida (años). Mejora = valor de 2022 menos valor de 2000.

-- COMPROBACIÓN: ¿el valor de 2000 de los tres primeros es normal, o 2000 fue un año anormalmente bajo? (puede matizar la respuesta)
SELECT pais, anio, esperanza_vida FROM v_paises_anio WHERE pais IN ('Malawi', 'Rwanda', 'Zambia') AND anio >= 1995 ORDER BY pais, anio;

-- CONSULTA FINAL
-- Se junta la vista v_paises_anio consigo misma (a = año 2000, b = año 2022) por el nombre del país.
-- Se descartan los países sin dato en alguno de los dos años (IS NOT NULL), porque con NULL el orden saldría mal.
-- Se usa 2022 y no el último año para que la comparación sea con el mismo año que la pregunta 1.
SELECT a.pais, a.region, a.esperanza_vida AS vida_2000, b.esperanza_vida AS vida_2022, b.esperanza_vida - a.esperanza_vida AS mejora FROM v_paises_anio a JOIN v_paises_anio b ON a.pais = b.pais WHERE a.anio = 2000 AND b.anio = 2022 AND a.esperanza_vida IS NOT NULL AND b.esperanza_vida IS NOT NULL ORDER BY mejora DESC LIMIT 10;

-- RESPUESTA: Malawi. Entre 2000 y 2022 su esperanza de vida pasó de 46,2 a 66,0 años: casi 20 años más.
-- Le siguen Rwanda (+19,7 años) y Zambia (+18,7 años). Los 10 primeros son de África al sur del Sahara.
-- LÍMITES: se miden años ganados, así que salen arriba los países que partían de muy abajo (en 2000 todos estaban entre 44 y 53 años).
-- Solo se comparan dos años: no se ve qué pasó en medio. Con estos datos no se puede decir por qué mejoraron.
