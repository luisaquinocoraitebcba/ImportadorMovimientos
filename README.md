# ImportadorMovimientos

Trabajo final del curso .NET.

## Tecnologías utilizadas

- .NET 10
- Entity Framework Core
- SQL Server 
- Git

## Funcionalidad

La aplicación:

- Lee un archivo CSV de movimientos.
- Valida cada fila.
- Guarda los movimientos válidos en SQL Server mediante Entity Framework Core.
- Informa filas rechazadas indicando línea y motivo.
- Genera un reporte final por cliente.

## Validaciones implementadas

- Cantidad de columnas.
- Cliente existente.
- Tipo de movimiento existente.
- Fecha válida.
- Importe numérico.
- Importe mayor que cero.

## Estructura del proyecto

ImportadorMovimientos

├── Data

│ ├── BancoDbContext.cs

│ └── Entities

├── Program.cs

├── appsettings.json

├── movimientos.csv

├── CrearBase.sql

└── README.md

## Configuración

1. Ejecutar el script `CrearBase.sql`.
2. Verificar la cadena de conexión en `appsettings.json`.
3. Ejecutar la aplicación.

## Datos iniciales

### Clientes

- 30111222 - Juan Perez
- 33444555 - Maria Gomez
- 27888999 - Carlos Lopez

### Tipos de movimiento

- INGRESO
- EGRESO

## Técnicas utilizadas

- StreamReader
- Entity Framework Core
- Scaffold-DbContext
- Include
- ThenInclude
- Where
- Sum

## Resultado

La aplicación muestra:

- Cantidad de filas válidas.
- Cantidad de filas rechazadas.
- Resumen por cliente:
  - DNI
  - Nombre
  - Cantidad de movimientos
  - Total ingresos
  - Total egresos
  - Saldo neto