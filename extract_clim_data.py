'''
Estás trabajando como analista para Zuber, una nueva empresa de viajes compartidos que se está lanzando en Chicago. 
Tu tarea es encontrar patrones en la información disponible. 
Quieres comprender las preferencias de los pasajeros y el impacto de los factores externos en los viajes.

Escribe un código para analizar los datos sobre el clima en Chicago en noviembre de 2017 desde el sitio web:

[https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html)

El nombre del DataFrame debe ser weather_records y tienes que especificarlo cuando buscas: attrs={"id": "weather_records"} . Imprime el DataFrame completo.
El DataFrame debe tener las siguientes columnas: ['Date', 'Precipitation', 'Snowfall', 'Snow Depth', 'Max Temperature', 'Min Temperature', 'Mean Temperature']

'''

import pandas as pd
import requests
from bs4 import BeautifulSoup

# URL de los datos del clima del mes de Noviembre de 2017.
URL = 'https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html'
# Realizar la solicitud GET a la URL
# y obtener el contenido HTML de la página
response = requests.get(URL)
# Verificar si la soicitud fue exitosa
if response.status_code == 200:
    # Parsear el contenido HTML
    soup = BeautifulSoup(response.text, 'lxml')
    # Extraer tabla de datos
    table = soup.find("table", attrs={"id": "weather_records"})
    # Extraer encabezados
    columns_name = [header.text.strip() for header in table.find_all('th')]
    # Extraer las filas para de la tabla
    rows = []
    for row in table.find_all('tr')[1:]:
        registers = [reg.text.strip() for reg in row.find_all('td')]
        rows.append(registers)
    weather_records = pd.DataFrame(rows, columns=columns_name)
    print(weather_records)
else:
    print("No se pudo acceder a la página. Revisa la URL o la conexión a internet")
