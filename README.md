# Zuber-Chicago-Project
Este proyecto (académico) de análisis de datos fue desarrollado para Zuber, una nueva empresa de viajes compartidos en Chicago. El objetivo principal es encontrar patrones en los datos de viajes en taxi, comprender las preferencias de los pasajeros y evaluar el impacto de factores externos, como el clima, en la frecuencia y duración de los viajes.

## Estructura del Proyecto
El repositorio está organizado de la siguiente manera:

- **EDA_hypotesis.ipynb:** Un cuaderno de Jupyter que contiene el Análisis de Datos Exploratorio (EDA) del proyecto y la prueba de hipótesis. Este archivo detalla el proceso paso a paso, incluyendo visualizaciones, y es el documento principal que muestra la metodología de análisis.

- **extract_clim_data.py:** Un script de Python que utiliza web scraping para extraer datos meteorológicos de una fuente externa.

- **id_hare_y_loop.sql:** Una consulta SQL que identifica los códigos de barrio del Aeropuerto Internacional O'Hare y el Loop.

- **meteorology_by_hour.sql:** Una consulta SQL que categoriza las condiciones climáticas por hora en "Good" (bueno) o "Bad" (malo), basándose en la descripción del clima.

- **project_sql_result_01.csv:** Un archivo CSV que contiene los resultados de una consulta SQL que muestra las 10 principales compañías de taxis en términos de número de viajes.

- **project_sql_result_04.csv:** Un archivo CSV que muestra el número promedio de viajes en los 10 principales barrios de destino.

- **project_sql_result_07.csv:** Un archivo CSV que contiene los datos necesarios para la prueba de hipótesis, con información sobre la duración de los viajes desde el Loop hasta el Aeropuerto Internacional O'Hare y las condiciones climáticas.

## Metodología
El análisis se llevó a cabo en varias fases:

1. **Extracción y Preparación de Datos:** Se extrajeron los datos relevantes de las bases de datos de Zuber y se complementaron con información meteorológica obtenida mediante web scraping.

2. **Análisis de Datos Exploratorio (EDA):** Se realizó un análisis detallado para identificar patrones clave, como las compañías de taxis más activas y los barrios de destino más populares. Los hallazgos principales y las visualizaciones se documentan en el cuaderno de Jupyter.

3. **Prueba de Hipótesis:** Se formuló y probó una hipótesis para determinar si las condiciones climáticas tienen un impacto estadísticamente significativo en la duración de los viajes.

## Hallazgos y Conclusiones Principales
A través del análisis, se obtuvieron los siguientes resultados clave:

- **Principales Empresas de Taxis:** Flash Cab, Taxi Affiliation Services y Medallion Leasin son las empresas con el mayor número de viajes.

- **Destinos Populares:** Los barrios de Loop, River North y Streeterville son los destinos más frecuentados por los pasajeros de Zuber.

- **Resultados de la Hipótesis:** La prueba de hipótesis se centró en la pregunta: "La duración promedio de los viajes desde el Loop hasta el Aeropuerto Internacional O'Hare cambia los sábados lluviosos". El análisis mostró que... (Aquí puedes agregar la conclusión de tu prueba de hipótesis. Por ejemplo: "...existe una diferencia estadísticamente significativa en la duración de los viajes en los sábados lluviosos en comparación con los días sin lluvia.")

## Tecnologías Utilizadas
- **SQL:** Para la extracción, filtrado y agregación de datos de las bases de datos.

- **Python:** Para la manipulación de datos, web scraping (requests, BeautifulSoup), análisis y prueba de hipótesis (pandas).

- **Jupyter Notebook:** Para el desarrollo del análisis y la visualización interactiva.