# Diseño de base de datos ANITEC · PostgreSQL V20

La fuente es el catálogo PostgreSQL 18.7 reconstruido con Flyway V1–V20 para Backend v1.0.1,
commit `4aec10c7f06606b4702c6d4ed65bf377d04fde26`. Los DDL contienen la estructura del esquema `public`
sin filas, historial de Flyway, propietarios ni privilegios.
[Migraciones v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/v1.0.1/src/main/resources/db/migration).

| Vista | Tablas | Columnas | FK físicas | Fuente |
| --- | ---: | ---: | ---: | --- |
| General | 29 | 235 | 20 | [DOT](v20-general.dot) |
| Livestock Management | 8 | 48 | 5 | [DOT](v20-livestock.dot) |
| Veterinary Care | 7 | 49 | 6 | [DOT](v20-care.dot) |
| Veterinary Linking | 3 | 22 | 1 | [DOT](v20-linking.dot) |
| Subscriptions | 3 | 33 | 2 | [DOT](v20-subscriptions.dot) |
| Identity and Access | 7 | 76 | 6 | [DOT](v20-identity.dot) |
| Notification | 1 | 7 | 0 | [DOT](v20-notification.dot) |

El catálogo incluye 29 PK, 16 restricciones UNIQUE, 63 CHECK, 187 columnas NOT NULL, 27 índices explícitos
y 8 triggers de usuario. PostgreSQL publica 72 índices contando los de las claves y restricciones UNIQUE.
Las dos FK compuestas y la restricción diferida de la reserva de códigos conservan sus columnas y acciones.

## Fuentes y reproducción

- [DDL completo](anitec-v20-postgresql.sql) con tablas, restricciones, extensiones, índices, funciones y triggers.
- [DDL para modeladores](anitec-v20-modeler.sql) con tablas, restricciones e índices. Usa el alias PostgreSQL `varchar`.
- [Fuentes DOT y generador](generate_diagrams.py) para los siete SVG de la sección 2.6. Con Python y Graphviz, desde la raíz del repositorio:

```sh
python docs/architecture/database-v20/generate_diagrams.py   docs/architecture/database-v20/anitec-v20-postgresql.sql   docs/architecture/database-v20 assets/images/database/v20
```

Se restauraron el catálogo original y ambos DDL en PostgreSQL local sin red. La restauración del DDL completo
coincidió con el volcado del catálogo de origen. La variante para modeladores reprodujo todas las tablas,
restricciones e índices. Los triggers y funciones se documentan en el DDL completo.

## Redgate Data Modeler

Se creó un modelo editable privado con **Create new model → Upload SQL → PostgreSQL 18 → Next → Choose file**
y se cargó `anitec-v20-modeler.sql`. Se verificaron las 29 tablas y las 20 FK por nombre y columnas en **File → Generate SQL**.
Redgate mostró 0 errores, 0 advertencias y 19 sugerencias de indexación. El SQL exportado normaliza algunos valores
por defecto a minúsculas, pierde la zona horaria de las columnas `timestamp with time zone` y omite los 27 índices
explícitos. Los SVG del informe se generan desde el catálogo de PostgreSQL para conservar los tipos y la
trazabilidad de las restricciones.
[Modelo editable de Redgate](https://datamodeler.redgate-platform.com/model/TPyIWn6XPNURPzk8sjvcELHmKQlDtmEF).

Para abrir el editable desde otra cuenta, el propietario puede usar **File → Share** y conceder acceso a esa cuenta.
Para reproducir el modelo en otro espacio, usar el flujo **Upload SQL** anterior.
[Importar un DDL en Redgate](https://documentation.red-gate.com/rgdm/physical-modeling/getting-started-with-physical-models/importing-from-ddl-sql-script-or-xml).
