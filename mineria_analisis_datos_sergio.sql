IF NOT EXISTS (
    SELECT name 
    FROM sys.databases 
    WHERE name = N'datosgenerales'
)
BEGIN
    CREATE DATABASE datosgenerales;
    PRINT 'Base de datos creada exitosamente.';
END
ELSE
BEGIN
    PRINT 'La base de datos ya existe.';
END

--DROP DATABASE datosgenerales;


--CREACIÓN DE LA TABLA DATOS PERSONALES
CREATE TABLE dbo.datospersonales (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Direccion VARCHAR(200) NULL,
    Ciudad VARCHAR(100) NULL,
    Num_Telefono VARCHAR(30) NULL,
    Email VARCHAR(120) NULL,
    Genero CHAR(1) NOT NULL CHECK (Genero IN ('M','F'))
);
--CREACIÓN TABLA SUCURSAL
--DROP TABLE 
CREATE TABLE dbo.sucursal (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_sucursal VARCHAR(126) NOT NULL,
    Ciudad VARCHAR(260) NOT NULL,
    Direccion VARCHAR(280) NULL,
    Cantidad_ventas_anuales DECIMAL(14,2) NOT NULL CHECK (Cantidad_ventas_anuales >= 0)
);

--CREACIÓN TABLA DATOS EMPLEADO
CREATE TABLE dbo.datosempleado (
    codigo VARCHAR(10) PRIMARY KEY,
    Fk_datospersonales INT NOT NULL,
    FK_Sucursal INT NOT NULL,
    Cargo VARCHAR(100) NOT NULL,
    Horario VARCHAR(100) NOT NULL,
    Salario DECIMAL(12,2) NOT NULL CHECK (Salario >= 0),
    CONSTRAINT Fk_empleado_persona FOREIGN KEY (Fk_datospersonales) REFERENCES dbo.datospersonales(ID),
    CONSTRAINT Fk_empleado_sucursal FOREIGN KEY (FK_Sucursal) REFERENCES dbo.sucursal(ID)
);

SELECT * FROM dbo.sucursal
SELECT * FROM dbo.datospersonales
SELECT * FROM dbo.datosempleado

SELECT a.id, a.nombre, a.Genero, salario
FROM dbo.datospersonales a
LEFT JOIN dbo.datosempleado b
ON a.id = b.Fk_datospersonales;


SELECT * FROM dbo.sucursal;


--Insertar sucursales
INSERT INTO dbo.sucursal (Nombre_sucursal, Ciudad, Direccion, Cantidad_ventas_anuales) VALUES
('Coppel Centro Histórico', 'Ciudad de México', 'Av. José María Pino Suárez 10, Centro', 18500000.00),
('Coppel Plaza Satélite', 'Ciudad de México', 'Plaza Satélite Local 45, Naucalpan', 22450000.00),
('Coppel Guadalajara Centro', 'Guadalajara', 'Av. Juárez 345, Centro', 16780000.00),
('Coppel Monterrey San Pedro', 'Monterrey', 'Av. Vasconcelos 1500, San Pedro', 19800000.00),
('Coppel Puebla Angelópolis', 'Puebla', 'Plaza Angelópolis Local 23', 14500000.00),
('Coppel Mérida Altabrisa', 'Mérida', 'Plaza Altabrisa Local 15', 12600000.00),
('Coppel Cancún Plaza Las Américas', 'Cancún', 'Plaza Las Américas Local 88', 18300000.00),
('Coppel Tijuana Plaza Río', 'Tijuana', 'Plaza Río Tijuana Local 120', 21500000.00),
('Coppel León Plaza Mayor', 'León', 'Plaza Mayor Local 65', 13900000.00),
('Coppel Veracruz Plaza Crystal', 'Veracruz', 'Plaza Crystal Local 42, Boca del Río', 11800000.00);

--Insertar datos personaless
INSERT INTO dbo.datospersonales (Nombre, Direccion, Ciudad, Num_Telefono, Email, Genero) VALUES
('Carlos Rodríguez Méndez', 'Calle Reforma 234, Col. Centro', 'Ciudad de México', '55-1234-5678', 'carlos.rodriguez@coppel.com', 'M'),
('Ana María Sánchez López', 'Av. Hidalgo 567, Col. Moderna', 'Guadalajara', '33-2345-6789', 'ana.sanchez@coppel.com', 'F'),
('Miguel Ángel Torres García', 'Blvd. Díaz Ordaz 789, Col. Del Valle', 'Monterrey', '81-3456-7890', 'miguel.torres@coppel.com', 'M'),
('Laura Patricia Ramírez Cruz', 'Calle 45 No. 123, Col. Industrial', 'Puebla', '222-456-7890', 'laura.ramirez@coppel.com', 'F'),
('Roberto Jiménez Hernández', 'Av. Yucatán 321, Col. Norte', 'Mérida', '999-567-8901', 'roberto.jimenez@coppel.com', 'M'),
('Sofia Alejandra Mendoza', 'Av. Tulum 654, SM 25', 'Cancún', '998-678-9012', 'sofia.mendoza@coppel.com', 'F'),
('Javier López Domínguez', 'Blvd. Agua Caliente 987, Col. Aviación', 'Tijuana', '664-789-0123', 'javier.lopez@coppel.com', 'M'),
('Gabriela Ortega Silva', 'Blvd. López Mateos 111, Col. Jardines', 'León', '477-890-1234', 'gabriela.ortega@coppel.com', 'F'),
('Fernando Castro Ruiz', 'Blvd. Ávila Camacho 222, Col. Reforma', 'Veracruz', '229-901-2345', 'fernando.castro@coppel.com', 'M'),
('Isabel Vargas Morales', 'Calle 60 No. 456, Col. Centro', 'Mérida', '999-012-3456', 'isabel.vargas@coppel.com', 'F');


--Insertar empleados de la coppel
INSERT INTO dbo.datosempleado (codigo, Fk_datospersonales, FK_Sucursal, Cargo, Horario, Salario) VALUES
('COPE001', 1, 1, 'Gerente de Tienda', 'Lunes a Viernes 8:00-18:00', 35000.00),
('COPE002', 2, 3, 'Subgerente', 'Lunes a Sábado 9:00-19:00', 28000.00),
('COPE003', 3, 4, 'Supervisor de Ventas', 'Martes a Domingo 10:00-20:00', 22000.00),
('COPE004', 4, 5, 'Jefe de Caja', 'Lunes a Viernes 8:00-17:00', 18000.00),
('COPE005', 5, 6, 'Asesor de Crédito', 'Lunes a Sábado 9:00-18:00', 16000.00),
('COPE006', 6, 7, 'Vendedor Senior', 'Miércoles a Domingo 11:00-21:00', 14000.00),
('COPE007', 7, 8, 'Coordinador de Inventario', 'Lunes a Viernes 7:00-16:00', 17000.00),
('COPE008', 8, 9, 'Recepcionista', 'Lunes a Sábado 8:00-17:00', 12000.00),
('COPE009', 9, 10, 'Auxiliar Administrativo', 'Lunes a Viernes 8:00-15:00', 13000.00),
('COPE010', 10, 6, 'Capturista de Datos', 'Martes a Sábado 10:00-19:00', 11000.00);