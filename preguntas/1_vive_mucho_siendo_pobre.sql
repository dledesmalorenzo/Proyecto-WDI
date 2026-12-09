-- PREGUNTA 1: ¿Se puede vivir mucho siendo pobre?
-- Indicadores: esperanza de vida (años) y PIB per cápita (US$ corrientes), año 2022.
-- Vista v_paises_anio: una fila por país y año, ya sin agregados.
-- Umbrales: "mucho" = 75 años o más; "pobre" = menos de 6.000 US$ por persona.
-- Son umbrales elegidos a mano: se pueden cambiar y hay que explicarlos en la presentación.
SELECT pais, region, anio, esperanza_vida, pib_per_capita_usd FROM v_paises_anio WHERE anio = 2022 AND esperanza_vida >= 75 AND pib_per_capita_usd < 6000 ORDER BY esperanza_vida DESC;
