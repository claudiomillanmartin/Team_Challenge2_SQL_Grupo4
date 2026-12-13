CREATE OR REPLACE TABLE shoppy.categorias (
    codigo_categoria STRING NOT NULL,
    nombre           STRING NOT NULL,
    PRIMARY KEY (codigo_categoria) NOT ENFORCED
);

CREATE OR REPLACE TABLE shoppy.ciudades (
    codigo_ciudad STRING NOT NULL,
    nombre        STRING NOT NULL,
    provincia     STRING NOT NULL,
    PRIMARY KEY (codigo_ciudad) NOT ENFORCED
);

CREATE OR REPLACE TABLE shoppy.proveedores (
    codigo_proveedor STRING NOT NULL,
    nombre           STRING NOT NULL,
    direccion        STRING NOT NULL,
    codigo_ciudad    STRING NOT NULL,
    PRIMARY KEY (codigo_proveedor) NOT ENFORCED,
    FOREIGN KEY (codigo_ciudad) REFERENCES shoppy.ciudades (codigo_ciudad) NOT ENFORCED
);

CREATE OR REPLACE TABLE shoppy.piezas (
    codigo_pieza     STRING  NOT NULL,
    nombre           STRING  NOT NULL,
    color            STRING  NOT NULL,
    precio           NUMERIC NOT NULL,
    codigo_categoria STRING  NOT NULL,
    PRIMARY KEY (codigo_pieza) NOT ENFORCED,
    FOREIGN KEY (codigo_categoria) REFERENCES shoppy.categorias (codigo_categoria) NOT ENFORCED
);

CREATE OR REPLACE TABLE shoppy.suministros (
    id_suministro    STRING NOT NULL,
    codigo_proveedor STRING NOT NULL,
    codigo_pieza     STRING NOT NULL,
    fecha            DATE   NOT NULL,
    cantidad         INT64  NOT NULL,
    PRIMARY KEY (id_suministro) NOT ENFORCED,
    FOREIGN KEY (codigo_proveedor) REFERENCES shoppy.proveedores (codigo_proveedor) NOT ENFORCED,
    FOREIGN KEY (codigo_pieza) REFERENCES shoppy.piezas (codigo_pieza) NOT ENFORCED
);