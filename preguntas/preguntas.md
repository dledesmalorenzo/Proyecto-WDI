# Preguntas del proyecto

## Borrador

1. **¿En las capitales con más gente hay mayor calidad de vida?**
   - Problema: la base no tiene población de ciudades.
   - Por decidir: sustituir "capitales con más gente" por un indicador del tema Población (población total o % urbana) y elegir qué indicador mide la calidad de vida.

2. **¿En las capitales más al sur del mundo hay mayor calidad de vida?**
   - Viable: `paises` tiene la latitud de cada capital.
   - Por decidir: qué indicador(es) miden la calidad de vida.
   - Cuidado: la latitud no explica nada por sí sola; hay que decir qué no se puede concluir.

3. **¿Qué continente tiene peor y mayor calidad de vida?**
   - Viable: `paises` tiene `region` (regiones del Banco Mundial, no continentes exactos).
   - Por decidir: qué indicador(es) miden la calidad de vida y qué año usar.
   - Cuidado: excluir agregados (`es_agregado = false`) y avisar de que región ≠ continente.

4. **¿En qué décadas ha habido mayor calidad de vida?**
   - Viable: `anios` tiene la columna `decada`.
   - Por decidir: qué indicadores usar; muchos empiezan en 1990 o 2000, así que limitan las décadas comparables.
   - Cuidado: decidir si se usa la media de países o el agregado «Mundo», y decirlo.

5. **¿Qué países viven más y qué tienen en común?**
   - Viable: esperanza de vida en `v_ultimo_dato` (indicador 'Esperanza de vida'), ordenada de mayor a menor.
   - Por decidir: qué indicadores comparar con la esperanza de vida para ver qué tienen en común.
   - Cuidado: mirar el año de cada dato y no afirmar causas (correlación no es causa).

## Pendiente de decidir (común a las preguntas)
- Indicador(es) de "calidad de vida": uno por tema (salud, economía, medio ambiente, energía, educación) y mostrarlos por separado, sin sumar unidades distintas.

## Ideas por comprobar
- **¿Cuál es la tasa de vacunación?** No aparece en el catálogo del PDF. Por comprobar buscando "vacun" en `indicadores.nombre` (con LIKE). Alternativa: mortalidad infantil o de menores de 5 años.
