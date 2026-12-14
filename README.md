# Team_Challenge2_SQL_Grupo4

Team Challenge · Sprint 06 · The Bridge (Data Science Online)

> **Grupo 4** 

Descripción del proyecto: Resolución de un misterio de asesinato con SQL sobre SQLite, diseño e implementación de un modelo relacional para la empresa Shoppy y su migración a BigQuery.

---

## Equipo

| Integrante | Rol | Parte que lidera | GitHub |
|---|---|---|---|
| Luz Maria Chaves | Scrum Master | Parte I (Murder Mystery), README y coordinación | [@luzma25](https://github.com/luzma25) |
| Adrián Sánchez | Dev 1 | Parte II: diagrama, diseño y esquema SQL | [@AdriSanchezr](https://github.com/AdriSanchezr) |
| Rocío de Moya García | Dev 2 | Parte II: datos sintéticos y testsgit bt de calidad | [@rociodemoya-rgb](https://github.com/rociodemoya-rgb) |
| Claudio Millán Martín | Dev 3 | Parte III: BigQuery | [@claudiomillanmartin](https://github.com/claudiomillanmartin) |


---

## Contenido del proyecto

### Parte I · Murder Mystery (`01_Murder_Mystery.ipynb`)
Resolvemos el caso encadenando consultas SQL sobre `data/sql-murder-mystery.db`:

1. **Informe de la escena del crimen** (`crime_scene_report`): localizamos el caso y a los dos testigos a partir de su dirección.
2. **Asesino**: cruzando `get_fit_now_member`, `person`, `drivers_license` y `get_fit_now_check_in` (membresía oro que empieza por «48Z», matrícula con «H42W» y check-in el 9 de enero) llegamos a un único sospechoso: **Jeremy Bowers**.
3. **Cerebro en la sombra**: su entrevista (`interview`) reveló que lo contrataron. Con el perfil que describía (`drivers_license`, `facebook_event_checkin`, `income`) identificamos a **Miranda Priestly**.

**Pistas clave:** membresía y vehículo, check-in del gimnasio y perfil de quien lo contrató.

### Parte II · Modelo de Shoppy (`02_Modelo_Shoppy.ipynb`)
- Diagrama entidad-relación: `docs/modelo_shoppy.png`
- Decisiones de diseño: relación N:M, normalización y tipos de datos (resumen breve).
- Esquema SQL: `sql/01_esquema.sql`
- Datos sintéticos: `generar_datos.py` (Faker, con semilla fija)
- Tests de calidad: `sql/02_tests_calidad.sql`

### Parte III · Shoppy en BigQuery (`03_Shoppy_BigQuery.ipynb`)
- Tablas y carga: `sql/bigquery/01_tablas.sql`
- Vistas: `sql/bigquery/02_vistas.sql`
- Consultas de negocio: `sql/bigquery/03_consultas.sql`
- Tests de calidad: `sql/bigquery/04_tests_calidad.sql`
- **ID del proyecto de BigQuery:** `id-del-proyecto`

---

## Estructura del repositorio

```
Team_Challenge2_SQL_Grupo4/
├── 01_Murder_Mystery.ipynb
├── 02_Modelo_Shoppy.ipynb
├── 03_Shoppy_BigQuery.ipynb
├── generar_datos.py
├── data/
│   ├── sql-murder-mystery.db
│   └── shoppy.db
├── sql/
│   ├── 01_esquema.sql
│   ├── 02_tests_calidad.sql
│   └── bigquery/
│       ├── 01_tablas.sql
│       ├── 02_vistas.sql
│       ├── 03_consultas.sql
│       └── 04_tests_calidad.sql
├── docs/modelo_shoppy.png
├── img/
├── AI_LOG.md
├── README.md
├── pyproject.toml
└── uv.lock
```

---

## Cómo reproducir el proyecto

### Requisitos
- [Git](https://git-scm.com/)
- [uv](https://docs.astral.sh/uv/) (gestor de entorno y dependencias)
- VS Code (o similar) con soporte para notebooks
- Una cuenta de Google con acceso al proyecto de BigQuery (solo para la Parte III)

### 1. Clonar el repositorio y preparar el entorno

```bash
git clone https://github.com/claudiomillanmartin/Team_Challenge2_SQL_Grupo4.git
cd Team_Challenge2_SQL_Grupo4
uv sync
```

`uv sync` instala las versiones exactas de `uv.lock`. En VS Code, selecciona como kernel de los notebooks el Python de la carpeta `.venv`.

### 2. Parte I
Abre `01_Murder_Mystery.ipynb` y ejecútalo (*Restart & Run All*). Usa `data/sql-murder-mystery.db`.

### 3. Parte II
Genera la base de datos de Shoppy desde cero:

```bash
uv run python generar_datos.py
```

Después abre `02_Modelo_Shoppy.ipynb` y ejecútalo (*Restart & Run All*). Los tests de `sql/02_tests_calidad.sql` deben devolver 0 filas.

### 4. Parte III
1. Asegúrate de tener acceso al proyecto de BigQuery `id-del-proyecto`.
2. Abre `03_Shoppy_BigQuery.ipynb`, ejecútalo e inicia sesión con tu cuenta de Google cuando se solicite.
3. Los tests de `sql/bigquery/04_tests_calidad.sql` deben devolver 0 filas.

---

## Flujo de trabajo en equipo

- Una rama por issue, con el formato `tipo/numero-descripcion` (por ejemplo, `feature/4-esquema-sql`).
- Commits siguiendo [Conventional Commits](https://www.conventionalcommits.org/es/) (`feat:`, `fix:`, `docs:`, `test:`, `chore:`...).
- `main` está protegida: todo entra mediante Pull Request con al menos 1 aprobación de otra persona.
- Tareas gestionadas con Issues y un tablero Kanban en GitHub Projects.

---

## Resultados y conclusiones

Resume aquí los resultados más relevantes:
- Parte I: el asesino es Jeremy Bowers, contratado por Miranda Priestly. Se llegó a ellos cruzando tablas con `JOIN` a partir de las pistas de los testigos.
- Parte II: decisiones de modelado más importantes.
- Parte III: diferencias entre SQLite y BigQuery, y coste de las consultas.


## Uso de IA

El registro de uso de herramientas de IA está en [`AI_LOG.md`](AI_LOG.md).
