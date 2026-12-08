PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS "proveedor_pieza";
DROP TABLE IF EXISTS "piezas";
DROP TABLE IF EXISTS "categorias";
DROP TABLE IF EXISTS "proveedores";

CREATE TABLE IF NOT EXISTS "proveedores" (
	"CodigoProveedor" INTEGER NOT NULL,
	"Nombre" TEXT NOT NULL CHECK(TRIM(Nombre) <> ''),
	"Direccion" TEXT,
	"Ciudad" TEXT,
	"Provincia" TEXT,
	PRIMARY KEY("CodigoProveedor")
);

CREATE TABLE IF NOT EXISTS "categorias" (
	"CodigoCategoria" INTEGER NOT NULL,
	"Nombre" TEXT NOT NULL CHECK(TRIM(Nombre) <> ''),
	PRIMARY KEY("CodigoCategoria")
);

CREATE TABLE IF NOT EXISTS "piezas" (
	"CodigoPieza" INTEGER NOT NULL,
	"Nombre" TEXT NOT NULL CHECK(TRIM(Nombre) <> ''),
	"Color" TEXT,
	"Precio" REAL NOT NULL CHECK(Precio >= 0),
	"CodigoCategoria" INTEGER NOT NULL,
	PRIMARY KEY("CodigoPieza"),
	FOREIGN KEY ("CodigoCategoria") REFERENCES "categorias"("CodigoCategoria")
	ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS "proveedor_pieza" (
	"CodigoProveedor" INTEGER NOT NULL,
	"CodigoPieza" INTEGER NOT NULL,
	"Fecha" TEXT NOT NULL,
	"Cantidad" INTEGER NOT NULL CHECK(Cantidad > 0),
	PRIMARY KEY("CodigoProveedor", "CodigoPieza", "Fecha"),
	FOREIGN KEY ("CodigoProveedor") REFERENCES "proveedores"("CodigoProveedor")
	ON UPDATE CASCADE ON DELETE RESTRICT,
	FOREIGN KEY ("CodigoPieza") REFERENCES "piezas"("CodigoPieza")
	ON UPDATE CASCADE ON DELETE RESTRICT
);
