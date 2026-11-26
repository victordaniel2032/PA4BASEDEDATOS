-- =====================================================================
-- PA4: PROGRAMACIÓN AVANZADA DE BASE DE DATOS
-- Caso: Gestión de Clientes, Productos y Operaciones
-- =====================================================================

-- 1. CREACIÓN DE LA BASE DE DATOS Y TABLAS
-- =====================================================================
CREATE DATABASE GestionEmpresa_PA4;
GO
USE GestionEmpresa_PA4;
GO

-- Tabla de Clientes
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Email VARCHAR(100)
);

-- Tabla de Productos
CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

-- Tabla para la auditoría del Trigger
CREATE TABLE AuditoriaProductos (
    AuditoriaID INT PRIMARY KEY IDENTITY(1,1),
    ProductoID INT,
    Accion VARCHAR(50),
    PrecioAnterior DECIMAL(10,2),
    PrecioNuevo DECIMAL(10,2),
    Fecha DATETIME DEFAULT GETDATE()
);
GO

-- Insertar datos de prueba iniciales
INSERT INTO Clientes (Nombre, Email) VALUES ('Empresa A', 'contacto@a.com'), ('Empresa B', 'ventas@b.com');
INSERT INTO Productos (Nombre, Precio, Stock) VALUES ('Laptop HP', 2500.00, 10), ('Mouse', 50.00, 3), ('Teclado', 120.00, 2);
GO


-- =====================================================================
-- ACTIVIDAD 1: AUTOMATIZACIÓN MEDIANTE DESENCADENADORES (TRIGGERS)
-- =====================================================================
-- Trigger que detecta cambios de precio y guarda en auditoría usando INSERTED y DELETED
CREATE TRIGGER trg_AuditarPrecioProducto
ON Productos
AFTER UPDATE
AS
BEGIN
    IF UPDATE(Precio)
    BEGIN
        INSERT INTO AuditoriaProductos (ProductoID, Accion, PrecioAnterior, PrecioNuevo)
        SELECT 
            i.ProductoID, 
            'ACTUALIZACIÓN DE PRECIO', 
            d.Precio, 
            i.Precio
        FROM inserted i
        INNER JOIN deleted d ON i.ProductoID = d.ProductoID;
    END
END;
GO

-- PRUEBA DEL TRIGGER
UPDATE Productos SET Precio = 2700.00 WHERE ProductoID = 1;
-- Verificar la tabla de auditoría
SELECT * FROM AuditoriaProductos;
GO


-- =====================================================================
-- ACTIVIDAD 2: FUNCIONES ESCALARES Y DE TIPO TABLA
-- =====================================================================

-- A) Función Escalar: Calcula el IGV (18%) de un precio
CREATE FUNCTION fn_CalcularIGV (@Precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Precio * 0.18;
END;
GO

-- B) Función de Tabla: Devuelve productos con stock menor al límite indicado
CREATE FUNCTION fn_ProductosBajoStock (@Limite INT)
RETURNS TABLE
AS
RETURN
(
    SELECT ProductoID, Nombre, Stock 
    FROM Productos 
    WHERE Stock < @Limite
);
GO

-- PRUEBAS DE LAS FUNCIONES
SELECT Nombre, Precio, dbo.fn_CalcularIGV(Precio) AS IGV_Calculado FROM Productos;
SELECT * FROM dbo.fn_ProductosBajoStock(5);
GO


-- =====================================================================
-- ACTIVIDAD 3: CURSOR Y EVALUACIÓN CRÍTICA
-- =====================================================================
-- Cursor: Recorre los productos con stock bajo y les aplica un descuento del 10%
DECLARE @ProdID INT, @PrecioActual DECIMAL(10,2);

DECLARE cursor_descuento CURSOR FOR 
SELECT ProductoID, Precio FROM Productos WHERE Stock < 5;

OPEN cursor_descuento;
FETCH NEXT FROM cursor_descuento INTO @ProdID, @PrecioActual;

WHILE @@FETCH_STATUS = 0
BEGIN
    UPDATE Productos SET Precio = @PrecioActual * 0.90 WHERE ProductoID = @ProdID;
    FETCH NEXT FROM cursor_descuento INTO @ProdID, @PrecioActual;
END;

CLOSE cursor_descuento;
DEALLOCATE cursor_descuento;
GO

-- PRUEBA DEL CURSOR
SELECT * FROM Productos; 
GO


-- =====================================================================
-- ACTIVIDAD 4: AUTENTICACIÓN, USUARIOS, ROLES Y SEGURIDAD
-- =====================================================================

-- 1. Crear un Login a nivel de servidor (Autenticación SQL)
-- Nota: Si ya existe, dará error, puedes ignorarlo o borrarlo antes.
CREATE LOGIN usuario_ventas WITH PASSWORD = 'Ventas2026!';
GO

-- 2. Crear el Usuario en la base de datos actual
CREATE USER usuario_ventas FOR LOGIN usuario_ventas;
GO

-- 3. Crear un Rol personalizado (Perfil de Ventas)
CREATE ROLE Rol_Ventas;
GO

-- 4. Asignar permisos al Rol
-- Puede ver y actualizar productos, y ver clientes.
GRANT SELECT, UPDATE ON Productos TO Rol_Ventas;
GRANT SELECT ON Clientes TO Rol_Ventas;
-- Se le deniega explícitamente el borrado
DENY DELETE ON Productos TO Rol_Ventas;
GO

-- 5. Agregar el usuario al rol
ALTER ROLE Rol_Ventas ADD MEMBER usuario_ventas;
GO
  
USE GestionEmpresa_PA4;
GO
EXECUTE AS USER = 'usuario_ventas';
GO
DELETE FROM Productos WHERE ProductoID = 1;
GO
REVERT;
GO
-- =====================================================================
-- FIN DEL SCRIPT
-- =====================================================================
