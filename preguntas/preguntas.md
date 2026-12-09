# Preguntas del proyecto

Cada pregunta tiene su archivo `.sql` con este orden: cabecera, verificaciones, comprobaciones, consulta final y respuesta.

## Preguntas elegidas

1. **¿Se puede vivir mucho siendo pobre?** (`1_vive_mucho_siendo_pobre.sql`)
   - Países con esperanza de vida alta y PIB per cápita bajo: las excepciones.
   - Decidido: año 2022, PIB en dólares corrientes (vista `v_paises_anio`), "mucho" = 75 años o más y "pobre" = menos de 6.000 US$.
   - Estado: respuesta escrita; comprobaciones por ejecutar (Líbano, Kosovo y Sri Lanka; el mínimo de 18,8 años).
   - Cuidado: no afirmar causas; un solo año.

2. **¿Qué país ha ganado más años de esperanza de vida entre 2000 y 2022?** (`2_mejora_desde_2000.sql`)
   - Decidido: indicador esperanza de vida, todos los países, comparando 2000 y 2022.
   - Estado: respuesta escrita; comprobación por ejecutar (historial de Malawi, Rwanda y Zambia).
   - Revisar: la consulta une la vista consigo misma (`JOIN` + alias, pero con la misma tabla); preguntar si vale.
   - Cuidado: se miden años ganados, así que salen arriba los que partían de muy abajo.

3. **¿Los países que más envejecen son los que menos hijos tienen?** (`3_envejecimiento_fecundidad.sql`)
   - Indicadores: población de 65 años o más (% del total) y tasa de fecundidad (hijos por mujer), año 2022.
   - Estado: rehecha paso a paso sin `CORR` (JOIN de `hechos` consigo misma + `AVG`); consultas por ejecutar, respuesta pendiente.
   - Cuidado: correlación no es causa; la excepción de Mónaco.

4. **¿Vivir en ciudades hace que uses más internet?** (`4_urbanizacion_internet.sql`)
   - Indicadores: población urbana (% del total) y usuarios de internet (% de la población), año 2022.
   - Estado: rehecha paso a paso sin `CORR` (JOIN de `hechos` consigo misma + `AVG`); consultas por ejecutar, respuesta pendiente.
   - Cuidado: los más urbanos son territorios pequeños; correlación no es causa.

5. **¿Los países ricos tienen más bosques o menos?** (`5_ricos_y_bosques.sql`)
   - Indicador: superficie forestal (% del territorio); la riqueza, con el grupo de ingresos de `paises`. Año 2022.
   - Estado: queda la media de bosque por grupo de ingresos (`JOIN`, `AVG`, `GROUP BY`); quitada la correlación (`CORR`).
   - Cuidado: la media simple no pesa el tamaño de cada país.

**Extra (bonus):** **¿Hay países con más líneas de móvil que habitantes?** (`extra_lineas_movil.sql`)
   - Indicador: líneas de móvil (por 100 habitantes); un valor por encima de 100 significa más líneas que personas.
   - Estado: terminada; Fiji excluido por un salto sospechoso en 2023 y 2024, Hong Kong se queda.

## Ideas descartadas o por comprobar
- ¿Viven más años los países cuya capital está más al sur? (latitud de la capital en `paises`).
- ¿Qué región tiene la mayor mortalidad infantil? (`region`, que no es continente exacto).
- ¿En qué década creció más la esperanza de vida? (`decada` en `anios`).
- ¿Cuál es la tasa de vacunación? No está en el catálogo del PDF; por comprobar con LIKE '%vacun%'.
- ¿En las capitales con más gente hay mayor calidad de vida? Descartada: no hay población de ciudades.
