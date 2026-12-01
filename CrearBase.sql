CREATE DATABASE ImportadorMovimientosDB;
GO

USE ImportadorMovimientosDB;
GO

CREATE TABLE Clientes
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Dni VARCHAR(20) NOT NULL UNIQUE,
    Nombre VARCHAR(100) NOT NULL
);
GO

CREATE TABLE TiposMovimiento
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Codigo VARCHAR(20) NOT NULL UNIQUE,
    Descripcion VARCHAR(100) NOT NULL
);
GO

CREATE TABLE Movimientos
(
    Id INT IDENTITY(1,1) PRIMARY KEY,

    ClienteId INT NOT NULL,

    TipoMovimientoId INT NOT NULL,

    Fecha DATE NOT NULL,

    Importe DECIMAL(18,2) NOT NULL,

    CONSTRAINT FK_Movimientos_Clientes
        FOREIGN KEY (ClienteId)
        REFERENCES Clientes(Id),

    CONSTRAINT FK_Movimientos_TiposMovimiento
        FOREIGN KEY (TipoMovimientoId)
        REFERENCES TiposMovimiento(Id)
);
GO

INSERT INTO Clientes
(
    Dni,
    Nombre
)
VALUES
('30111222', 'Juan Perez'),
('33444555', 'Maria Gomez'),
('27888999', 'Carlos Lopez');
GO

INSERT INTO TiposMovimiento
(
    Codigo,
    Descripcion
)
VALUES
(
    'INGRESO',
    'Movimiento de ingreso'
),
(
    'EGRESO',
    'Movimiento de egreso'
);
GO
