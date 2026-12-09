# Preguntas del proyecto

## Preguntas elegidas

1. **¿Se puede vivir mucho siendo pobre?**
   - Países con esperanza de vida alta y PIB per cápita bajo: las excepciones.
   - Por decidir: qué PIB usar (dólares corrientes o PPA) y qué umbrales para "mucho" y "pobre".
   - Cuidado: no afirmar causas (correlación no es causa); mirar el año de cada dato.

2. **¿Qué país ha ganado más años de esperanza de vida entre 2000 y 2022?**
   - Por decidir: indicador (mortalidad infantil o esperanza de vida) y si se acota a una región.
   - Cuidado: no todos los países tienen dato en 2000; fijarse en los años disponibles.

3. **¿Los países que más envejecen son los que menos hijos tienen?**
   - Indicadores: población de 65 años o más (% del total) y tasa de fecundidad (hijos por mujer).
   - Cuidado: correlación no es causa; excluir agregados.

4. **¿Vivir en ciudades hace que uses más internet?**
   - Indicadores: población urbana (% del total) y usuarios de internet (% de la población).
   - Cuidado: correlación no es causa; mirar el año de cada dato.

5. **¿Los países ricos tienen más bosques o menos?**
   - Indicadores: superficie forestal (% del territorio) y PIB per cápita.
   - Cuidado: la superficie forestal empieza en 1990; excluir agregados.

**Extra (bonus, si da tiempo):** **¿Hay países con más líneas de móvil que habitantes?**
   - Indicador: líneas de móvil (por 100 habitantes); un valor por encima de 100 significa más líneas que personas.
   - Por decidir: qué año usar y si se cruza con el uso de internet.
   - Cuidado: una persona puede tener varias líneas; no equivale a "más gente con móvil".

## Ideas descartadas o por comprobar
- ¿Viven más años los países cuya capital está más al sur? (latitud de la capital en `paises`).
- ¿Qué región tiene la mayor mortalidad infantil? (`region`, que no es continente exacto).
- ¿En qué década creció más la esperanza de vida? (`decada` en `anios`).
- ¿Cuál es la tasa de vacunación? No está en el catálogo del PDF; por comprobar con LIKE '%vacun%'.
- ¿En las capitales con más gente hay mayor calidad de vida? Descartada: no hay población de ciudades.
