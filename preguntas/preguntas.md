# Mis preguntas del proyecto

Cada pregunta tiene su archivo `.sql` con este orden: cabecera, verificaciones, comprobaciones, consulta final y respuesta.

## Preguntas elegidas

1. **¿Se puede vivir mucho siendo pobre?** (`1_vive_mucho_siendo_pobre.sql`)
   - Busco países con esperanza de vida alta y PIB per cápita bajo.
   - Decidí: año 2022, PIB en dólares corrientes (vista `v_paises_anio`), "mucho" = 75 años o más y "pobre" = menos de 6.000 US$.
   - Estado: respuesta escrita. Me falta ejecutar las comprobaciones (Líbano, Kosovo y Sri Lanka) y revisar el mínimo de 18,8 años.
   - Cuidado: no afirmo causas y solo miro un año.

2. **¿Qué país ha ganado más años de esperanza de vida entre 2000 y 2022?** (`2_mejora_desde_2000.sql`)
   - Decidí: esperanza de vida, todos los países, comparando 2000 y 2022.
   - Estado: respuesta escrita. Me falta ejecutar la comprobación (historial de Malawi, Rwanda y Zambia).
   - Por revisar: uno la vista consigo misma (`JOIN` con alias, pero con la misma tabla) y quiero confirmar que vale.
   - Cuidado: salen arriba los que partían de muy abajo.

3. **¿Los países que más envejecen son los que menos hijos tienen?** (`3_envejecimiento_fecundidad.sql`)
   - Indicadores: población de 65 años o más (% del total) y hijos por mujer, año 2022.
   - Estado: terminada. La hice paso a paso comparando dos medias (20 % o más de mayores frente a 5 % o menos).
   - Cuidado: que vayan juntos no es causa; la excepción es Mónaco.

4. **¿Vivir en ciudades hace que uses más internet?** (`4_urbanizacion_internet.sql`)
   - Indicadores: población urbana (% del total) y usuarios de internet (% de la población), año 2022.
   - Estado: terminada. Misma idea que la 3, con umbrales de 80 % y 30 %.
   - Cuidado: muchos de los más urbanos son territorios pequeños; la excepción es Liechtenstein.

5. **¿Los países ricos tienen más bosques o menos?** (`5_ricos_y_bosques.sql`)
   - Indicador: superficie forestal (% del territorio). Mido la riqueza con el grupo de ingresos de `paises`. Año 2022.
   - Estado: terminada, con la media de bosque por grupo de ingresos (`JOIN`, `AVG`, `GROUP BY`).
   - Cuidado: la media simple no pesa el tamaño de cada país.

**Extra (la más sorprendente):** **¿Hay países con más líneas de móvil que habitantes?** (`extra_lineas_movil.sql`)
   - Indicador: líneas de móvil por 100 habitantes; más de 100 significa más líneas que personas.
   - Estado: terminada. Excluyo Fiji por un salto sospechoso en 2023 y 2024 y me quedo con Hong Kong.

## Ideas que descarté o que dejo para comprobar
- ¿Viven más años los países cuya capital está más al sur? (latitud de la capital en `paises`).
- ¿Qué región tiene la mayor mortalidad infantil? (`region`, que no es un continente exacto).
- ¿En qué década creció más la esperanza de vida? (`decada` en `anios`).
- ¿Cuál es la tasa de vacunación? No está en el catálogo del PDF; la comprobaría con `LIKE '%vacun%'`.
- ¿En las capitales con más gente hay mayor calidad de vida? La descarté porque no hay población de ciudades.
