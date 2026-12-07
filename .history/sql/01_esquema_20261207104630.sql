

```sql

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS suministros;
DROP TABLE IF EXISTS piezas;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS ciudades;
DROP TABLE IF EXISTS categorias;

CREATE TABLE categorias (
    codigo_categoria TEXT PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE
        CHECK (length(trim(nombre)) > 0)
);

CREATE TABLE ciudades (
    codigo_ciudad INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL
        CHECK (length(trim(nombre)) > 0),
    provincia TEXT NOT NULL
        CHECK (length(trim(provincia)) > 0),
    UNIQUE (nombre, provincia)
);

CREATE TABLE proveedores (
    codigo_proveedor TEXT PRIMARY KEY,
    nombre TEXT NOT NULL
        CHECK (length(trim(nombre)) > 0),
    direccion TEXT NOT NULL
        CHECK (length(trim(direccion)) > 0),
    codigo_ciudad INTEGER NOT NULL,
    FOREIGN KEY (codigo_ciudad)
        REFERENCES ciudades(codigo_ciudad)
);

CREATE TABLE piezas (
    codigo_pieza TEXT PRIMARY KEY,
    nombre TEXT NOT NULL
        CHECK (length(trim(nombre)) > 0),
    color TEXT NOT NULL
        CHECK (length(trim(color)) > 0),
    precio NUMERIC NOT NULL
        CHECK (precio >= 0),
    codigo_categoria TEXT NOT NULL,
    FOREIGN KEY (codigo_categoria)
        REFERENCES categorias(codigo_categoria)
);

CREATE TABLE suministros (
    id_suministro INTEGER PRIMARY KEY,
    codigo_proveedor TEXT NOT NULL,
    codigo_pieza TEXT NOT NULL,
    fecha TEXT NOT NULL,
    cantidad INTEGER NOT NULL
        CHECK (cantidad > 0),
    FOREIGN KEY (codigo_proveedor)
        REFERENCES proveedores(codigo_proveedor),
    FOREIGN KEY (codigo_pieza)
        REFERENCES piezas(codigo_pieza)
);
```