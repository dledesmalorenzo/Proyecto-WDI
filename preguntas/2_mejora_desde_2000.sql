-- Pregunta 2: ¿Qué país ha ganado más años de esperanza de vida entre 2000 y 2022?
-- Uso la esperanza de vida (años) y calculo la mejora como el valor de 2022 menos el de 2000.

-- Comprobación: miro si el valor de 2000 de los tres primeros es normal o si 2000 fue un año anormalmente
-- bajo, porque podría matizar mi respuesta.
SELECT pais, anio, esperanza_vida FROM v_paises_anio WHERE pais IN ('Malawi', 'Rwanda', 'Zambia') AND anio >= 1995 ORDER BY pais, anio;

-- Consulta final
-- Junto la vista v_paises_anio consigo misma (a = año 2000, b = año 2022) por el nombre del país.
-- Descarto los países sin dato en alguno de los dos años (IS NOT NULL), porque con NULL el orden saldría mal.
-- Uso 2022 y no el último año para comparar con el mismo año que en la pregunta 1.
SELECT a.pais, a.region, a.esperanza_vida AS vida_2000, b.esperanza_vida AS vida_2022, b.esperanza_vida - a.esperanza_vida AS mejora FROM v_paises_anio a JOIN v_paises_anio b ON a.pais = b.pais WHERE a.anio = 2000 AND b.anio = 2022 AND a.esperanza_vida IS NOT NULL AND b.esperanza_vida IS NOT NULL ORDER BY mejora DESC LIMIT 10;

-- Respuesta: Malawi, que pasó de 46,2 a 66,0 años entre 2000 y 2022 (casi 20 más). Le siguen Rwanda y
-- Zambia, y los 10 primeros son de África al sur del Sahara. Me parece una buena noticia, aunque en parte
-- sale arriba quien partía de más abajo.
-- Límites: solo comparo dos años y no puedo decir por qué mejoraron.
