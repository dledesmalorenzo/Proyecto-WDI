-- PREGUNTA 1: ¿Se puede vivir mucho siendo pobre?
-- Indicadores: esperanza de vida (años) y PIB per cápita (US$ corrientes), año 2022.
-- Vista v_paises_anio: una fila por país y año, ya sin agregados.
-- Umbrales: "mucho" = 75 años o más; "pobre" = menos de 6.000 US$ por persona.
-- Referencia (2022, 209 países con los dos datos): esperanza de vida media 73,1 años y PIB per cápita medio de 21.201 US$, así que 75 años queda por encima de la media y 6.000 US$ bastante por debajo.

-- VERIFICACIÓN: rango de esperanza de vida y PIB per cápita en 2022, para saber si los umbrales son razonables.
SELECT COUNT(*) AS paises, MIN(esperanza_vida) AS vida_min, AVG(esperanza_vida) AS vida_media, MAX(esperanza_vida) AS vida_max, MIN(pib_per_capita_usd) AS pib_min, AVG(pib_per_capita_usd) AS pib_medio, MAX(pib_per_capita_usd) AS pib_max FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida IS NOT NULL AND pib_per_capita_usd IS NOT NULL;
-- VERIFICACIÓN: el mínimo de esperanza de vida en 2022 es de 18,8 años, que no es normal: ¿qué países tienen los valores más bajos?
SELECT pais, region, anio, esperanza_vida FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida IS NOT NULL ORDER BY esperanza_vida ASC LIMIT 5;

-- COMPROBACIÓN: ¿el PIB bajo de los tres primeros es estable o ha caído de golpe? (puede matizar la respuesta)
SELECT pais, anio, esperanza_vida, pib_per_capita_usd FROM v_paises_anio WHERE pais IN ('Líbano', 'Kosovo', 'Sri Lanka') AND anio >= 2015 ORDER BY pais, anio;

-- CONSULTA FINAL
SELECT pais, region, anio, esperanza_vida, pib_per_capita_usd FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida >= 75 AND pib_per_capita_usd < 6000 ORDER BY esperanza_vida DESC;

-- RESPUESTA: Sí. En 2022 salen 10 países con 75 años o más de esperanza de vida y menos de 6.000 US$ de PIB per cápita.
-- El primero es Líbano, con 78 años y unos 3.654 US$ por persona; le siguen Kosovo (77,6 años) y Sri Lanka (77,3 años).
-- 7 de los 10 son de la región Oriente Medio, Norte de África, Afganistán y Pakistán.
-- LÍMITES: un solo año (2022); PIB en dólares corrientes, no en poder adquisitivo; los umbrales (75 años y 6.000 US$) los he elegido yo.
-- Que salgan juntos no explica por qué: con estos datos no se puede decir qué causa que vivan más.
