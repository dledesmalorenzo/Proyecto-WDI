-- Pregunta 1: ¿Se puede vivir mucho siendo pobre?
-- Uso la esperanza de vida (años) y el PIB per cápita (US$ corrientes) del año 2022.
-- Trabajo con la vista v_paises_anio, que tiene una fila por país y año y ya no trae agregados.
-- Defino los umbrales yo: "mucho" = 75 años o más y "pobre" = menos de 6.000 US$ por persona.
-- Referencia (2022, 209 países con los dos datos): la esperanza de vida media es de 73,1 años y el PIB per
-- cápita medio de 21.201 US$, así que 75 años queda por encima de la media y 6.000 US$ bastante por debajo.

-- Verificación: miro el rango de esperanza de vida y PIB per cápita en 2022 para saber si mis umbrales son
-- razonables.
SELECT COUNT(*) AS paises, MIN(esperanza_vida) AS vida_min, AVG(esperanza_vida) AS vida_media, MAX(esperanza_vida) AS vida_max, MIN(pib_per_capita_usd) AS pib_min, AVG(pib_per_capita_usd) AS pib_medio, MAX(pib_per_capita_usd) AS pib_max FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida IS NOT NULL AND pib_per_capita_usd IS NOT NULL;
-- Verificación: el mínimo de esperanza de vida en 2022 es de 18,8 años y no me parece normal, así que miro
-- qué países tienen los valores más bajos.
SELECT pais, region, anio, esperanza_vida FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida IS NOT NULL ORDER BY esperanza_vida ASC LIMIT 5;

-- Comprobación: miro si el PIB bajo de los tres primeros es estable o ha caído de golpe, porque podría
-- matizar mi respuesta.
SELECT pais, anio, esperanza_vida, pib_per_capita_usd FROM v_paises_anio WHERE pais IN ('Líbano', 'Kosovo', 'Sri Lanka') AND anio >= 2015 ORDER BY pais, anio;

-- Consulta final
SELECT pais, region, anio, esperanza_vida, pib_per_capita_usd FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida >= 75 AND pib_per_capita_usd < 6000 ORDER BY esperanza_vida DESC;

-- Respuesta: Sí. En 2022 hay 10 países con 75 años o más de esperanza de vida y menos de 6.000 US$ por
-- persona. El primero es Líbano (78 años y unos 3.654 US$), seguido de Kosovo y Sri Lanka. Me llama la
-- atención que 7 de los 10 sean de la misma región (Oriente Medio, Norte de África, Afganistán y Pakistán).
-- Límites: solo miro 2022, el PIB está en dólares corrientes y los umbrales los elegí yo. No puedo decir
-- por qué viven más.
