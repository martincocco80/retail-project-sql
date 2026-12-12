# Retail Project SQL

Proyecto del curso de SQL de Coderhouse. Base de datos de un comercio minorista con categorías, clientes, productos y ventas, desarrollada en PostgreSQL.

## Contenido

`script.sql` crea las tablas con sus restricciones (claves primarias, claves foráneas, UNIQUE, NOT NULL y CHECK), carga los datos iniciales dentro de una transacción, aplica un aumento de precios a la categoría Ropa y elimina una venta de prueba.

## Cómo ejecutarlo

1. Crear la base de datos `retail_project` desde pgAdmin o DBeaver (o con `CREATE DATABASE retail_project;`).
2. Abrir un editor SQL conectado a `retail_project`.
3. Ejecutar `script.sql` completo (en DBeaver con Alt+X).

El script empieza borrando las tablas si ya existen, por lo que se puede ejecutar varias veces y siempre deja la base en el mismo estado.

## Tablas

| Tabla | Descripción |
|---|---|
| categorias | Rubros de productos |
| clientes | Datos de clientes, email único y edad mínima de 18 años |
| productos | Precio mayor a 0 y stock no negativo, relacionada con categorias |
| ventas | Relacionada con clientes y productos |

Motor: PostgreSQL 18
