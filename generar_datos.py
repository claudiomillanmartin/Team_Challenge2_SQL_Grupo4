'''
#Paso 0: Se ha creado un archivo sql con las consultas CREATE TABLE que crean las tablas, los campos y sus requirements

#Paso 1: importo librerías
import pandas as pd
import sqlite3

#Paso 2: creo la base de datos y el cursor
conexion = sqlite3.connect("shoppy.db")
cursor_shoppy = conexion.cursor()

#Paso 3: abro el archivo sql y lo leo para crear las tablas
archivo = open("sql/01_esquema.sql", "r", encoding="utf-8")
texto_sql = archivo.read()
archivo.close()

#Paso 4: ejecuto el script sql en la base de datos
cursor_shoppy.executescript(texto_sql)

#Paso 5: guardo y cierro
conexion.commit()
conexion.close()
'''
'''Enunciado:
No tenemos datos reales de Shoppy, así que los generáis con la librería Faker en un script `generar_datos.py`
que cree `data/shoppy.db` desde cero ejecutando vuestro esquema. Como mínimo:

- Categorias: 6
- Proveedores: 30
- Piezas: 100
- Suministros: 3000 y 2 años

Los datos tienen que ser coherentes: una ciudad siempre en la misma provincia, precios razonables para cada categoría, fechas que no estén en el futuro.
Fijad una semilla (`random.seed()` y `Faker.seed()`) para que cualquiera que ejecute el script obtenga los mismos datos.
'''

#Importamos librerías (random y faker) y creamos semilla para que siempre cree los mismos datos
import random
from faker import Faker
fake = Faker("es_ES") #para lo que genere lo genere en español
Faker.seed(88)
random.seed(88)

#le he dado a la IA el esquema que tenemos que seguir y le he pedido los metodos fake que hay para rellenar las tablas, me ha dado:
'''Métodos más útiles para tu diagrama (Provincias, Ciudades, Proveedores, Piezas, Suministros)
Ubicación (Provincias, Ciudades, Proveedores):
fake.state() -> provincia / comunidad / estado   
fake.city() -> ciudad   
fake.street_address() -> dirección con calle y número  
fake.postcode() -> código postal

Empresas y textos (Proveedores, Categorias, Piezas):
fake.company() -> nombre de empresa   
fake.word() -> una palabra suelta   
fake.sentence() -> una frase corta

Fechas (Suministros):
fake.date_between(start_date="-1y", end_date="today") -> fecha en un rango (con .isoformat() pasa a texto YYYY-MM-DD)   
fake.date_this_year() -> fecha dentro del año actual

Números:
fake.random_int(min=1, max=100) -> entero en un rango (similar a random.randint(1, 100))
fake.pyfloat(left_digits=2, right_digits=2, positive=True) -> decimal positivo (útil si quieres un float de Faker, aunque round(random.uniform(...), 2) es muy directo)

Para los valores únicos, usar fake.unique()

Como veo que para componentes electrónicos no va a ser fino, se lo he pedido a la IA:
"dame una lista de 6 categorías de componentes electrónicos, y otra lista de 100 piezas de componentes electronicos" y me ha dado las dos listas que luego voy a usar'''

# Voy a crear una lista por tabla. Y dentro va a tener una tupla por fila. Empezamos creando de abajo a arriba (las que no tienen FK primero)
# Orden: Categorias - Ciudades - Proveedores - Piezas - Suministros
#Las claves primarias van a tener formato AAA####, y para que sea ordenado las creamos con un bucle for. Definimos el numero máximo de claves (num_loquesea).
# Como lo vamos a hacer varias veces, vamos a crear una funcion para crear códigos

def crear_codigo(tabla, num, prefijo = None):
    if prefijo:
        clave = prefijo.upper() #Si queremos coger un prefijo concreto en lugar de los tres primeros dígitos, se pone como argumento
    else:
        clave = tabla.upper()[0:3]
    
    return clave + str(num).zfill(4) #le pregunté a Gemini por un método para llenar con 0 a la izqda, y me dio ".zfill"

# Apuntamos aquí el número de registros de las tablas, si se cambia aquí se cambia en todo el código.
num_ciudades = 100
num_proveedores = 30
num_piezas = 100
num_suministros = 3000


# Creamos la Tabla 1: CATEGORIAS

categorias = []
tipos_categoria = [ # Esta lista se la pedí a ChatGPT
    "1,21 gigavatios",
    "Circuitos del tiempo",
    "Sensor de las 88 millas por hora",
    "Núcleo del condensador de fluzo",
    "Enlace con Hill Valley",
    "Tablero del DeLorean",
]
num_categorias = len(tipos_categoria)

for n in range(num_categorias):
    cod_categoria = crear_codigo("categorias", n + 1)
    nombre_categoria = tipos_categoria[n]
    categorias.append((cod_categoria, nombre_categoria))

# print(categorias)


# Creamos la Tabla 3: CIUDADES
'''aquí he pedido ayuda a la IA para "asignar cada ciudad a su provincia correspondiente" enseñandole la lista de 50 provincias que ya tenía,
y pidiéndole que me generara un diccionario con la correspondencia entre esas ciudades y su provincia'''

ciudades_base = {
    "La Coruña": ["La Coruña", "Santiago de Compostela", "Ferrol"],
    "Cantabria": ["Santander", "Torrelavega", "Castro-Urdiales"],
    "Guipúzcoa": ["Donostia / San Sebastián", "Irun", "Errenteria"],
    "Cádiz": ["Jerez de la Frontera", "Algeciras", "San Fernando", "Cádiz"],
    "Santa Cruz de Tenerife": ["Santa Cruz de Tenerife", "San Cristóbal de La Laguna"],
    "Álava": ["Vitoria-Gasteiz", "Llodio"],
    "Melilla": ["Melilla"],
    "Vizcaya": ["Bilbao", "Barakaldo", "Getxo"],
    "Tarragona": ["Tarragona", "Reus"],
    "Soria": ["Soria", "Almazán"],
    "Lleida": ["Lleida", "Mollerussa"],
    "Barcelona": ["Barcelona", "L'Hospitalet de Llobregat", "Badalona", "Sabadell", "Terrassa"],
    "Ceuta": ["Ceuta"],
    "Baleares": ["Palma", "Calvià", "Manacor", "Ibiza"],
    "Pontevedra": ["Vigo", "Pontevedra", "Vilagarcía de Arousa"],
    "León": ["León", "Ponferrada"],
    "La Rioja": ["Logroño", "Calahorra"],
    "Guadalajara": ["Guadalajara", "Azuqueca de Henares"],
    "Sevilla": ["Sevilla", "Dos Hermanas", "Alcalá de Guadaíra"],
    "Las Palmas": ["Las Palmas de Gran Canaria", "Telde"],
    "Granada": ["Granada", "Motril"],
    "Cáceres": ["Plasencia", "Cáceres"],
    "Almería": ["Almería", "Roquetas de Mar"],
    "Burgos": ["Burgos", "Miranda de Ebro"],
    "Segovia": ["Segovia", "Cuéllar"],
    "Zamora": ["Zamora", "Benavente"],
    "Albacete": ["Albacete", "Hellín"],
    "Madrid": ["Madrid", "Móstoles", "Alcalá de Henares", "Fuenlabrada", "Getafe", "Leganés"],
    "Teruel": ["Teruel", "Alcañiz"],
    "Jaén": ["Jaén", "Linares"],
    "Málaga": ["Málaga", "Marbella", "Vélez-Málaga"],
    "Lugo": ["Lugo", "Monforte de Lemos"],
    "Asturias": ["Gijón", "Oviedo", "Avilés"],
    "Badajoz": ["Badajoz", "Mérida"],
    "Navarra": ["Pamplona", "Tudela"],
    "Ávila": ["Ávila", "Arévalo"],
    "Girona": ["Girona", "Figueres"],
    "Castellón": ["Castelló de la Plana", "Vila-real"],
    "Huesca": ["Huesca", "Monzón"],
    "Huelva": ["Huelva", "Lepe"],
    "Ourense": ["Ourense", "Verín"],
    "Salamanca": ["Salamanca", "Béjar"],
    "Valladolid": ["Valladolid", "Medina del Campo"],
    "Alicante": ["Alicante", "Elche", "Torrevieja"],
    "Zaragoza": ["Zaragoza", "Calatayud"],
    "Valencia": ["Valencia", "Gandía", "Torrent", "Paterna"],
    "Toledo": ["Toledo", "Talavera de la Reina"],
    "Cuenca": ["Cuenca", "Tarancón"],
    "Murcia": ["Murcia", "Cartagena", "Lorca"],
    "Palencia": ["Palencia", "Aguilar de Campoo"],
}

ciudades = []
n = 1 #el número en el que empezamos

for nombre_provincia, lista_ciudades in ciudades_base.items():
    for nombre_ciudad in lista_ciudades: #una vez "dentro" de una provincia con código, recorre uno a uno los nombres de las ciudades y va asignando, siempre con el tope de 100
        if n > num_ciudades:
            break
        cod_ciudad = crear_codigo("ciudades", n)
        ciudades.append((cod_ciudad, nombre_ciudad, nombre_provincia))
        n += 1

# print(ciudades)


# Creamos la Tabla 4: PROVEEDORES
#cod_proveedor, nombre_proveedor, direccion, cod_ciudad

proveedores = []
n = 1
codigos_ciudad = [c[0] for c in ciudades]

for n in range(num_proveedores):
    cod_proveedor = crear_codigo("proveedores", n + 1)
    nombre_proveedor = fake.unique.company()
    direccion = fake.street_address()
    cod_ciudad = random.choice(codigos_ciudad)

    proveedores.append((cod_proveedor, nombre_proveedor, direccion, cod_ciudad))

# print(proveedores)


# Creamos la Tabla 5: PIEZAS
# Le pido a ChatGPT un diccionario catálogo de piezas y categorías (como hicimos con ciudades)
catalogo = {
    "1,21 gigavatios": [
        "Regulador lineal de 5 V",
        "Regulador lineal de baja caída (LDO)",
        "Convertidor reductor DC-DC (buck)",
        "Convertidor elevador DC-DC (boost)",
        "Convertidor reductor-elevador DC-DC (buck-boost)",
        "Controlador de fuente flyback",
        "Puente rectificador monofásico",
        "Diodo rectificador de silicio",
        "Diodo Schottky de potencia",
        "Diodo Zener de 5,1 V",
        "Diodo supresor de transitorios (TVS)",
        "Fusible rearmable PTC",
        "Varistor de óxido metálico (MOV)",
        "Termistor NTC limitador de corriente de arranque",
        "Supercondensador de doble capa",
        "Inductor de potencia blindado",
        "Transformador de impulsos",
    ],
    "Circuitos del tiempo": [
        "Cristal de cuarzo de 32,768 kHz",
        "Cristal de cuarzo de 16 MHz",
        "Resonador cerámico de 8 MHz",
        "Oscilador de cuarzo compensado en temperatura (TCXO)",
        "Oscilador de cuarzo controlado por tensión (VCXO)",
        "Oscilador MEMS",
        "Circuito integrado de reloj en tiempo real (RTC)",
        "Temporizador bipolar 555",
        "Temporizador dual 556",
        "Multivibrador monoestable",
        "Contador binario síncrono",
        "Contador decimal con salidas decodificadas",
        "Divisor de frecuencia programable",
        "Sintetizador de frecuencia PLL",
        "Generador de reloj programable",
        "Búfer de distribución de reloj",
        "Circuito integrado de línea de retardo digital",
    ],
    "Sensor de las 88 millas por hora": [
        "Sensor digital de temperatura",
        "Termistor NTC de medida",
        "Sensor de temperatura Pt100",
        "Termopar tipo K",
        "Sensor capacitivo de humedad relativa",
        "Sensor barométrico MEMS",
        "Acelerómetro MEMS de tres ejes",
        "Giroscopio MEMS de tres ejes",
        "Magnetómetro de tres ejes",
        "Sensor de efecto Hall lineal",
        "Interruptor magnético de láminas (reed)",
        "Codificador óptico incremental",
        "Fotodiodo PIN",
        "Fototransistor infrarrojo",
        "Sensor de distancia óptico por tiempo de vuelo (ToF)",
        "Transductor ultrasónico de 40 kHz",
        "Galga extensométrica resistiva",
    ],
    "Núcleo del condensador de fluzo": [
        "Microcontrolador de 8 bits",
        "Microcontrolador ARM Cortex-M",
        "Matriz de puertas programable (FPGA)",
        "Dispositivo lógico programable complejo (CPLD)",
        "Memoria EEPROM serie I2C",
        "Memoria flash NOR serie SPI",
        "Memoria SRAM asíncrona",
        "Memoria FRAM serie",
        "Registro de desplazamiento de 8 bits",
        "Multiplexor analógico de 8 canales",
        "Decodificador lógico de 3 a 8 líneas",
        "Disparador Schmitt inversor",
        "Comparador de tensión de colector abierto",
        "Amplificador operacional de entrada y salida rail-to-rail",
        "Convertidor analógico-digital delta-sigma",
        "Convertidor digital-analógico de 12 bits",
        "Expansor de entradas y salidas I2C",
    ],
    "Enlace con Hill Valley": [
        "Transceptor CAN de alta velocidad",
        "Transceptor RS-485 semidúplex",
        "Transceptor RS-232",
        "Transceptor de radio de 2,4 GHz",
        "Módulo Bluetooth de bajo consumo (BLE)",
        "Módulo Wi-Fi",
        "Módulo de radio LoRa",
        "Módulo receptor GNSS",
        "Circuito integrado lector NFC",
        "Receptor infrarrojo demodulado de 38 kHz",
        "Diodo emisor infrarrojo de 940 nm",
        "Controlador Ethernet físico (PHY)",
        "Puente USB a UART",
        "Aislador digital de dos canales",
        "Adaptador bidireccional de nivel lógico",
        "Antena cerámica de 2,4 GHz",
    ],
    "Tablero del DeLorean": [
        "Pantalla LED de siete segmentos",
        "Pantalla LED de catorce segmentos",
        "Matriz LED de 8 x 8",
        "Pantalla LCD alfanumérica de 16 x 2",
        "Pantalla OLED gráfica",
        "Pantalla TFT LCD en color",
        "LED rojo de 5 mm",
        "LED RGB direccionable",
        "Indicador LED de barra de diez segmentos",
        "Tubo indicador Nixie",
        "Pantalla fluorescente de vacío (VFD)",
        "Controlador de pantalla LED multiplexada",
        "Pulsador táctil momentáneo",
        "Codificador rotativo mecánico con pulsador",
        "Zumbador piezoeléctrico activo",
        "Altavoz miniatura de 8 ohmios",
    ],
}
#codigo_pieza - nombre_pieza - color - precio - codigo_categoria
piezas = []
n = 1 #el número en el que empezamos
colores = [
    "Azul petróleo",
    "Verde salvia",
    "Terracota",
    "Lavanda empolvado",
    "Mostaza ocre",
    "Borgoña profundo",
    "Azul medianoche",
    "Rosa palo",
    "Verde esmeralda",
    "Gris pizarra",
]
mapa_categorias = {} 
for c in categorias:
    mapa_categorias[c[1]] = c[0] #genera un diccionario del tipo nombre_cat : cod_cat, así podemos buscar por nombre que es lo que tenemos en el catálogo

for categoria, lista_piezas in catalogo.items():
    for nombre_pieza in lista_piezas:
        if n > num_piezas:
            break
        cod_pieza = crear_codigo("piezas", n)
        color = random.choice(colores)
        precio = fake.pyfloat(right_digits=2, min_value=0.50, max_value=35.00) #podríamos complicarlo y poner rangos según categorías
        cod_categoria = mapa_categorias[categoria]
        piezas.append((cod_pieza, nombre_pieza, color, precio, cod_categoria))
        n += 1

# print(piezas)

# Creamos la Tabla 6: SUMINISTROS
#codigo_suministro, codigo_proveedor, codigo_pieza, cantidad, fecha

suministros =[]
#Queremos que cada cod_suministro de una sola combinación de proveedor + pieza + fecha? o podemos dejar que haya un proveedor que pida la misma pieza en la misma fecha? (habría que hacerlo con un while)

for n in range (num_suministros):
    cod_suministro = crear_codigo("suministros", n + 1)
    cod_proveedor = random.choice(proveedores)[0]
    cod_pieza = random.choice(piezas)[0]
    cantidad = fake.random_int(min=1, max=500)
    fecha = fake.date_between(start_date="-2y", end_date="today").isoformat() #aquí busqué "DateParseType" para entender cómo le tenía que poner la fecha
    suministros.append((cod_suministro, cod_proveedor, cod_pieza, cantidad, fecha))

# print(suministros)
