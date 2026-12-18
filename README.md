# Análisis de criminalidad en Londres con BigQuery
 
Proyecto de análisis exploratorio en SQL sobre el dataset público de crímenes de Londres de Google BigQuery. A partir de preguntas de negocio, se construyeron consultas para entender cómo evoluciona la criminalidad, qué tipos de crimen predominan y cómo se distribuyen por distrito.
 
## Objetivo
 
Practicar el recorrido completo de un análisis de datos: partir de una pregunta, traducirla a una consulta SQL, visualizar el resultado y extraer conclusiones. El proyecto se realizó para aprender a trabajar con BigQuery y el ecosistema de Google Cloud.
 
## Datos
 
- **Fuente:** dataset público `bigquery-public-data.london_crime.crime_by_lsoa` (BigQuery public datasets).
- **Período:** 2008 a 2016.
- **Columnas utilizadas:**
  - `year`: año del registro.
  - `borough`: distrito de Londres.
  - `major_category`: categoría general del crimen.
  - `minor_category`: subcategoría del crimen.
  - `value`: cantidad de crímenes registrados.
 
## Herramientas
 
- Google BigQuery (modo sandbox) y SQL estándar.
- Visualización de resultados con la pestaña de gráficos de BigQuery Studio y Data Studio.
- Técnicas SQL aplicadas: agregaciones (`SUM`, `GROUP BY`), subconsultas correlacionadas, `CASE WHEN`, funciones de ventana (`ROW_NUMBER`) con `QUALIFY`, y ordenamiento de resultados.
 
## Preguntas de negocio y resultados
 
### 1. ¿Cómo evolucionó la cantidad total de crímenes por año?
 
Consulta: [`consultas/crimenes_por_anio.sql`](consultas/crimenes_por_anio.sql)
 
![Cantidad de crímenes por año](imagenes/crimenes_por_anio.png)
 
La cantidad anual se mantiene relativamente estable, entre unos 680 mil y 740 mil crímenes por año. Hay una baja en 2013 y 2014, y una recuperación hasta niveles similares a los de 2008 en 2016. No hay una tendencia clara de crecimiento ni de descenso sostenido en el período.
 
### 2. ¿Qué tipos de crimen son los más frecuentes?
 
Consulta: [`consultas/tipos_de_crimenes.sql`](consultas/tipos_de_crimenes.sql)
 
![Cantidad de crímenes por tipo](imagenes/tipo_de_crimen.png)
 
*Theft and Handling* (robos y hurtos) es la categoría más frecuente, con cerca de 2,6 millones de casos. Le sigue *Violence Against the Person* con alrededor de 1,5 millones. Entre ambas concentran aproximadamente dos tercios de todos los crímenes registrados. *Burglary*, *Criminal Damage* y *Drugs* ocupan los siguientes lugares, mientras que *Fraud or Forgery* y *Sexual Offences* tienen una participación muy baja en este dataset.
 
### 3. ¿Cómo se distribuye cada tipo de crimen en sus subcategorías?
 
Consulta: [`consultas/porcentaje_de_crimenes.sql`](consultas/porcentaje_de_crimenes.sql)
 
Para cada subcategoría (`minor_category`) se calcula qué porcentaje representa dentro de su categoría general (`major_category`). Se usa una subconsulta correlacionada que obtiene el total de cada categoría general y lo usa como denominador.
 
**Theft and Handling (robos y hurtos)**
 
![Subcategorías de Theft and Handling](imagenes/theft.png)
 
*Other Theft* representa el 36,8% de la categoría, seguida por *Theft From Motor Vehicle* (21,4%), *Theft From Shops* (13%) y *Other Theft Person* (11,6%). Esto explica por qué *Other Theft* aparece tan arriba en el top 5 de todos los distritos (pregunta 5): es la subcategoría más grande de la categoría más grande.
 
**Violence Against the Person**
 
![Subcategorías de Violence Against the Person](imagenes/violence.png)
 
Tres subcategorías concentran la mayor parte: *Harassment* (29,4%), *Assault with Injury* (28,9%) y *Common Assault* (26,6%), con pesos muy parecidos entre sí. *Wounding/GBH* ronda el 8%, y *Murder* tiene una participación mínima.
 
**Burglary**
 
![Subcategorías de Burglary](imagenes/burglary.png)
 
Casi dos tercios de los robos con allanamiento ocurren en viviendas (*Burglary in a Dwelling*, 65,1%), y el 34,9% restante en otros edificios.
 
**Criminal Damage**
 
![Subcategorías de Criminal Damage](imagenes/criminal_damage.png)
 
Los daños a vehículos (*Criminal Damage To Motor Vehicle*) son los más frecuentes, con el 42,1%. Los siguen los daños a viviendas (24,4%), otros daños (23%) y daños a otros edificios (10,5%).
 
**Drugs**
 
![Subcategorías de Drugs](imagenes/drugs.png)
 
La posesión (*Possession Of Drugs*) explica el 91,8% de los delitos de drogas registrados, frente al 7,6% de tráfico (*Drug Trafficking*). *Other Drugs* queda por debajo del 1%.
 
**Robbery**
 
![Subcategorías de Robbery](imagenes/robbery.png)
 
El 91,8% de los robos con violencia o intimidación se dirige contra bienes personales (*Personal Property*) y el 8,2% contra bienes de negocios (*Business Property*).
 
**Fraud or Forgery**
 
![Subcategorías de Fraud or Forgery](imagenes/fraud.png)
 
El 72,1% de los casos pertenece a *Counted per Victim* y el 27,9% a *Other Fraud & Forgery*. *Counted per Victim* es un criterio de registro (cómo se cuenta el caso) más que un tipo específico de fraude, por lo que esta categoría aporta poca información sobre qué tipo de fraude predomina.
 
**Sexual Offences**
 
![Subcategorías de Sexual Offences](imagenes/sexual_offences.png)
 
*Other Sexual* representa el 78,9% y *Rape* el 21,1% de la categoría.

### 4. ¿Qué distritos concentran más crímenes?
 
Consulta: [`consultas/crimenes_por_distrito.sql`](consultas/crimenes_por_distrito.sql)
 
![Cantidad de crímenes por distrito](imagenes/crimenes_por_distrito.png)
 
Westminster encabeza el ranking con una diferencia grande: cerca de 455 mil crímenes, por encima de Lambeth, Southwark y Camden, que siguen en ese orden. En el otro extremo, City of London registra una cantidad mínima. Estas cifras son absolutas y no están ajustadas por población ni por superficie, por lo que no permiten decir que un distrito sea "más peligroso" que otro.
 
### 5. ¿Cuáles son los 5 crímenes más frecuentes en cada distrito?
 
Consulta: [`consultas/top_5_por_distrito.sql`](consultas/top_5_por_distrito.sql)
 
Se usa `ROW_NUMBER() OVER (PARTITION BY borough ...)` junto con `QUALIFY` para quedarse con las cinco subcategorías principales de cada distrito.
 
Un hallazgo llamativo es que *Other Theft* aparece en todos los distritos, en el primer o segundo lugar. Esto se debe en parte a que es una subcategoría genérica ("otros robos") dentro de *Theft and Handling*, la categoría más grande del dataset. Por eso resulta poco específica y limita la capacidad de este ranking para distinguir el perfil de cada distrito.
 
### 6. ¿Qué distritos crecieron o disminuyeron más entre 2011 y 2016?
 
Consulta: [`consultas/var_porcentual.sql`](consultas/var_porcentual.sql)
 
![Variación porcentual por distrito](imagenes/var_porcentual.png)
 
La variación porcentual se calcula con `SUM(CASE WHEN year = ... THEN value ...)` para comparar 2016 contra 2011 en cada distrito. La mayoría de los distritos se movió en un rango de aproximadamente -15% a +33%. City of London se destaca con un aumento cercano al 157%, pero ese número es engañoso: como es el distrito con menos crímenes en términos absolutos, un cambio pequeño en cantidad produce una variación porcentual enorme.
 
## Conclusiones
 
- La criminalidad total en Londres se mantuvo estable entre 2008 y 2016, con una caída temporal en 2013-2014.
- Los robos y hurtos (*Theft and Handling*) y los delitos de violencia contra las personas representan la mayor parte de los crímenes.
- Westminster concentra por lejos la mayor cantidad de crímenes. Es una cifra absoluta, y podría estar influida por el flujo de personas que recibe el distrito, algo que este análisis no permite confirmar.
- *Other Theft* es una subcategoría dominante en todos los distritos, lo que reduce el poder de diferenciación del top 5 por distrito.
- La variación porcentual debe interpretarse junto con los valores absolutos, como muestra el caso de City of London.
 
## Limitaciones y próximos pasos
 
- Normalizar los crímenes por población o superficie de cada distrito para poder comparar entre ellos.
- Analizar la evolución anual por distrito, no solo comparar 2011 y 2016, porque comparar dos años puntuales puede ocultar lo ocurrido en el medio.
- Repetir el top 5 por distrito excluyendo *Other Theft* para ver el perfil específico de cada uno.
- Agregar gráficos de torta con la composición de cada tipo de crimen por subcategoría.
