# Calidad de vida en el mundo

Este es mi proyecto final de SQL del bootcamp. Quería saber si los datos del Banco Mundial pueden contestar preguntas sencillas sobre cómo se vive en el mundo, así que me hice cinco, las resolví con PostgreSQL y las dibujé en Power BI.

## Cómo lo hice

Cada pregunta tiene su propio archivo `.sql` y lo escribí poco a poco: primero compruebo que el indicador existe y en qué unidad viene, después hago pruebas pequeñas, y solo al final lanzo la consulta buena. Así sé qué está pasando en cada paso.

Hay tres reglas que me puse desde el principio:

- Solo cuento países, no grupos como «Mundo», que se mezclan con todo.
- Comparo siempre el mismo año y solo países que tengan los dos datos.
- No mezclo indicadores con unidades distintas.

Y todo con lo que hemos visto en clase: `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `CASE` y `JOIN`.

## Las cinco preguntas

### 1. ¿Se puede vivir mucho siendo pobre?
Sí. En 2022 hay 10 países donde se vive 75 años o más con menos de 6.000 US$ de PIB por persona. Siete de ellos están en Oriente Medio, Norte de África, Afganistán y Pakistán.

[Consulta](preguntas/1_vive_mucho_siendo_pobre.sql) · [Gráfico](capturas/1_esperanza_vida_pib.png)

### 2. ¿Qué país ganó más años de esperanza de vida entre 2000 y 2022?
Malawi: pasó de 46,2 a 66,0 años, casi 20 más. Rwanda y Zambia van pegados. Los diez primeros son todos de África al sur del Sahara, y tiene su lógica: partían de muy abajo, así que tenían más margen para mejorar.

[Consulta](preguntas/2_mejora_desde_2000.sql) · [Gráfico](capturas/2_mejora_esperanza_vida.png)

### 3. ¿Los países con más población urbana tienen más usuarios de internet?
Sí, y bastante. Donde el 80 % o más vive en ciudades, de media un 91,6 % usa internet. Donde solo el 30 % o menos, un 38 %.

Pero una media esconde excepciones, así que añadí un gráfico con un punto por país y coloreado por región. Ahí se ve que la tendencia sube, y también que Liechtenstein rompe la regla: solo un 14,7 % de población urbana y, aun así, un 97,9 % con internet.

[Consulta](preguntas/3_urbanizacion_internet.sql) · [Barras](capturas/3_urbanizacion_internet_barras.png) · [Un punto por país](capturas/3_urbanizacion_internet_por_pais.png)

### 4. ¿Los países ricos tienen más superficie de bosque o menos?
No hay una escalera clara. Los países de ingreso mediano alto son los que más bosque tienen de media (37,8 %), por delante de los de ingreso alto (32,4 %). Los de ingreso bajo son los que menos (25,1 %). Ojo, porque son medias simples por grupo: un país enorme pesa lo mismo que uno diminuto.

[Consulta](preguntas/4_ricos_y_bosques.sql) · [Gráfico](capturas/4_bosque_por_ingresos.png)

### 5. ¿Hay países con más líneas de móvil que habitantes?
Esta es la más curiosa. Hay 137 países con más de 100 líneas por cada 100 habitantes. Hong Kong lidera con 365 (datos de 2024), seguido de Montenegro (222) y Sint Maarten (205). Dejé fuera a Fiji porque daba un salto sospechoso en 2023 y 2024. Y conviene leerlo con calma: una persona puede tener varias líneas o SIM.

[Consulta](preguntas/5_lineas_movil.sql) · [Gráfico](capturas/5_lineas_movil.png)

## Lo que me llevo

La riqueza no lo explica todo. Los datos tampoco dicen por qué pasan las cosas, solo señalan dónde mirar. Y una media sola puede esconder mucho: ver cada país en un punto me enseñó más que dos cifras.

También descarté una pregunta por el camino: si los países con más mayores tienen menos hijos por mujer. Salía un resultado clarísimo, pero me di cuenta de que casi era circular, porque un país envejece en buena parte justo porque nacen pocos niños. Prefiero quitar una pregunta a presentar un resultado que no aporta nada.

## ¿Qué haría distinto?

Con más tiempo, ponderaría por población para que cada país no pese igual, miraría varios años en vez de solo 2022, añadiría la mediana junto a la media y controlaría por una tercera variable, como los ingresos. También haría el panel con filtros por región y año. Los umbrales (80 %, 30 %…) los elegí yo, y eso también se puede discutir.

## Preguntas que me quedaron pendientes

- ¿Viven más años los países cuya capital está más al sur?
- ¿Qué región tiene la mayor mortalidad infantil?
- ¿En qué década creció más la esperanza de vida?
- ¿Y la tasa de vacunación? No la encontré en el catálogo.

## Qué hay en el repositorio

```
preguntas/        una consulta .sql por pregunta, y preguntas.md
preguntas/datos/  resultados en CSV y Excel para Power BI
capturas/         los gráficos del panel, por pregunta
exploracion/      consultas para conocer los datos
```

Para repetirlo: carga los datos del Banco Mundial en PostgreSQL (tablas `hechos`, `paises`, `indicadores` y `anios`), ejecuta cada `.sql` en orden, exporta el resultado a CSV (ya hay copias en `preguntas/datos/`) y cárgalo en Power BI.
