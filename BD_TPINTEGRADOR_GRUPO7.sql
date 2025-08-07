USE [master]
GO

CREATE DATABASE TPINTEGRADOR
GO

USE TPINTEGRADOR
GO

CREATE TABLE [Articulos]
(
	[ID_Articulo] [char](5) NOT NULL,
	[ID_Vendedor_Articulo] [char](5) NOT NULL,
	[Nombre_Articulo] [nvarchar](50) NOT NULL,
	[Descripcion_Articulo] [nvarchar](100) NOT NULL,
	[Precio_Articulo] [decimal](8, 2) NOT NULL,
	[ID_Categoria_Articulo] [char](5) NOT NULL,
	[Stock_Articulo] [int] NOT NULL,
	[ImagenURL] char(100) NULL,
	Estado_Articulo bit default 1 not null,
)
GO
ALTER table Articulos ADD CONSTRAINT pk_articulos PRIMARY KEY(ID_Articulo)
GO

CREATE TABLE [dbo].[Categorias](
	[ID_Categoria] [char](5) NOT NULL,
	[Nombre] [nvarchar](50) NOT NULL,
	[Descripcion] [nvarchar](100) NOT NULL,
	ACTIVO bit default 1 not null,
)
GO
ALTER table Categorias ADD CONSTRAINT pk_catergorias PRIMARY KEY(ID_Categoria)
GO

CREATE TABLE [dbo].[Detalle_Transacciones](
	[ID_Transaccion_DT] INT NOT NULL,
	[ID_Articulo_DT] [char](5) NOT NULL,
	[Cantidad] [int] NOT NULL,
	[PU] [decimal](8, 2) NOT NULL,
)
GO
ALTER table Detalle_Transacciones ADD CONSTRAINT pk_dt PRIMARY KEY(ID_Transaccion_DT, ID_Articulo_DT)

CREATE TABLE [dbo].[Transacciones](
	[ID_Transaccion] INT IDENTITY (1,1) NOT NULL,
	[ID_Comprador] [char](5) NOT NULL,
	[Total] [decimal](8, 2) NOT NULL,
--	[Envio] [decimal](8, 2) NOT NULL,
	[Fecha] [date] DEFAULT getdate() NOT NULL,
)
GO

ALTER table Transacciones ADD CONSTRAINT pk_transacciones PRIMARY KEY(ID_Transaccion)

CREATE TABLE [dbo].[Usuarios](
	[ID_USUARIO] [char](5) NOT NULL,
	[NOMBRE] [nvarchar](50) NOT NULL,
	[CORREO] [nvarchar](50) NOT NULL,
	[TELEFONO] [char](20) NULL,
	[DIRECCION] [nvarchar](50) NULL,
	[ADMINISTRADOR] [bit] default 0 NOT NULL,
	[ACTIVO] [bit] default 1 NOT NULL,
	[PASSWORD] [nvarchar](60) NOT NULL,
)
GO
ALTER TABLE Usuarios ADD CONSTRAINT UK_Usuarios UNIQUE (NOMBRE, CORREO)
GO

ALTER TABLE Usuarios ADD CONSTRAINT pk_usuarios PRIMARY KEY (ID_USUARIO)
GO

-- FKs:
ALTER TABLE Articulos ADD CONSTRAINT fk_art_users FOREIGN KEY(ID_Vendedor_Articulo) REFERENCES Usuarios(ID_USUARIO)
GO

ALTER TABLE Articulos ADD CONSTRAINT fk_art_cat FOREIGN KEY(ID_Categoria_Articulo) REFERENCES Categorias(ID_Categoria)
GO

ALTER TABLE Transacciones ADD CONSTRAINT fk_trans_comprador FOREIGN KEY(ID_Comprador) REFERENCES Usuarios(ID_USUARIO)
GO

ALTER TABLE Detalle_Transacciones ADD CONSTRAINT fk_dt_trans FOREIGN KEY(ID_Transaccion_DT) REFERENCES Transacciones(ID_Transaccion)
GO

ALTER TABLE Detalle_Transacciones ADD CONSTRAINT fk_dt_art FOREIGN KEY(ID_Articulo_DT) REFERENCES Articulos(ID_Articulo)
GO

-- Procedures Usuarios:
CREATE PROCEDURE spAgregarUsuario
	(@NOMBRE nvarchar(50), @CORREO nvarchar(50), @TELEFONO char(20), @DIRECCION nvarchar(50), @PASSWORD nvarchar(60))
AS
	INSERT INTO Usuarios(ID_USUARIO, NOMBRE, CORREO, TELEFONO, DIRECCION, PASSWORD)
	VALUES (CONCAT('U', FORMAT((SELECT COUNT(*) FROM Usuarios), '0000')), @NOMBRE, @CORREO, @TELEFONO, @DIRECCION, @PASSWORD)
GO

create procedure spModificarUsuario
	(@ID char(5), @NOMBRE nvarchar(50), @CORREO nvarchar(50), @TELEFONO char(20), 
	 @DIRECCION nvarchar(50), @PASSWORD nvarchar(60), @ADMIN bit, @ESTADO bit)
AS
	UPDATE Usuarios
	SET NOMBRE=@NOMBRE, CORREO=@CORREO, TELEFONO=@TELEFONO,
	DIRECCION=@DIRECCION, PASSWORD=@PASSWORD, ADMINISTRADOR=@ADMIN, ACTIVO=@ESTADO
	WHERE ID_USUARIO=@ID
GO

create procedure spBajaUsuario
	@ID char(5)
AS
	UPDATE Usuarios SET ACTIVO=0
	WHERE ID_USUARIO=@ID
GO

-- Procedures Articulos:

CREATE PROCEDURE spAgregarArticulo
	(@id_vend char(5), @nombre nvarchar(50), @desc nvarchar(100),
	 @precio decimal(8,2), @categ char(5), @stock int, @imagenurl nvarchar(100))
AS
	INSERT INTO Articulos(ID_Articulo, ID_Vendedor_Articulo, 
			Nombre_Articulo, Descripcion_Articulo, 
			Precio_Articulo, ID_Categoria_Articulo, Stock_Articulo, ImagenURL)
	VALUES
	(FORMAT((SELECT COUNT(*) FROM Articulos), '00000'),
	@id_vend, @nombre, @desc, @precio, @categ, @stock, @imagenurl)
GO



CREATE PROCEDURE spModificarArticulo
	(@id_art char(5), @nombre nvarchar(50), @desc nvarchar(100),
	 @precio decimal(8,2), @categ char(5), @stock int, @estado bit)
AS
	UPDATE Articulos
	SET Nombre_Articulo=@nombre,
		Descripcion_Articulo=@desc,
		Precio_Articulo=@precio, 
		ID_Categoria_Articulo=@categ, 
		Stock_Articulo=@stock,
		Estado_Articulo=@estado
	WHERE ID_Articulo=@id_art
GO

create procedure spBajaArticulo
	@id_art char(5)
as
	UPDATE Articulos
	set Estado_Articulo = 0
	where Articulos.ID_Articulo = @id_art
GO

-- Procedures Categorias:
CREATE PROCEDURE spModificarCategoria
	(@ID char(5), @NOMBRE nvarchar(50), @DESCRIPCION nvarchar(50), @ESTADO bit)
AS
	UPDATE Categorias
	SET NOMBRE=@NOMBRE, DESCRIPCION=@DESCRIPCION, ACTIVO=@ESTADO
	WHERE ID_CATEGORIA=@ID
GO

CREATE PROCEDURE spBajaCategoria
	@ID CHAR(5)
AS
	UPDATE Categorias
	SET ACTIVO = 0
	WHERE ID_CATEGORIA = @ID
GO

CREATE PROCEDURE spAgregarCategoria
	(@NOMBRE nvarchar(50), @DESCRIPCION nvarchar(50))
AS
	INSERT INTO Categorias(ID_Categoria, Nombre, Descripcion)
	VALUES (CONCAT('CA', FORMAT((SELECT COUNT(*) FROM Categorias), '000')), @NOMBRE, @DESCRIPCION)
GO

-- Procedures Transacciones:

USE TPINTEGRADOR
GO

CREATE PROCEDURE spAgregarTrDevuelveId
	(@id int output, @IDCOMPRADOR char(5),@TOTAL decimal(8,2))
AS
BEGIN
	INSERT INTO Transacciones (ID_Comprador,Total)
	VALUES (@IDCOMPRADOR,@TOTAL)

	--setea el valor de @id al último identity creado, para después pedirlo
	SET @id = SCOPE_IDENTITY();

END
GO

-- Procedures Detalle_Transacciones

CREATE PROCEDURE spAgregarDetalleTransacciones
	(@idTransaccion int, @idArticulo char(5), @cant int, @precioUnitario decimal(8,2))
AS
	INSERT INTO Detalle_Transacciones (ID_Transaccion_DT, ID_Articulo_DT, Cantidad, PU)
	VALUES (@idTransaccion, @idArticulo, @cant, @precioUnitario)
GO

-- Triggers:
CREATE TRIGGER trBajaArticulosVendedor
ON Usuarios
AFTER UPDATE
AS
BEGIN
SET NOCOUNT ON;
UPDATE Articulos SET Estado_Articulo = (SELECT ACTIVO FROM INSERTED)
WHERE ID_Vendedor_Articulo = (SELECT ID_USUARIO FROM INSERTED)
END
GO

CREATE TRIGGER trBajaArticulosCategoria
ON Categorias
AFTER UPDATE
AS
BEGIN
SET NOCOUNT ON;
UPDATE Articulos SET Estado_Articulo = (SELECT ACTIVO FROM INSERTED)
WHERE ID_Categoria_Articulo = (SELECT ID_Categoria FROM INSERTED)
END
GO

CREATE TRIGGER trReducirStock
ON Detalle_Transacciones
AFTER INSERT
AS
BEGIN
SET NOCOUNT ON;
UPDATE Articulos SET Stock_Articulo = (Stock_Articulo - (SELECT Cantidad FROM inserted))
WHERE ID_Articulo = (SELECT ID_Articulo_DT FROM inserted)
END
GO


-- CARGA DE DATOS

INSERT INTO Usuarios(ID_USUARIO, NOMBRE, CORREO, PASSWORD, ADMINISTRADOR)
	VALUES ('ADMIN', 'admin', 'admin@comprasventa.com', '$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u', 1)
GO

EXEC spAgregarUsuario 'carlos','carlos@gmail.com','4981 - 0634','J Pueyrredón - 1086 - PB','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'martin','martin@gmail.com','4653 - 5641','San Jerónimo - 2327','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'lucas','lucas@gmail.com','453 - 1175','9 De Julio - 3400 ','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'camila','camila@gmail.com','4981 - 0634','C Pellegrini - 1079 - 1','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'luciana','luciana@gmail.com','4653 - 5641','Tiraxi - 910 ','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'adrian','adrian@gmail.com','453 - 1175','C Pellegrini - 190','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'jorge','jorge@gmail.com','4658 - 5148','C Pellegrini - 2080','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'bot','bot@gmail.com','453 - 1175','Sarratea 800','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'roberto','roberto@gmail.com','4653 - 5641','Sarratea 697 PA','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'carlos2','carlos2@gmail.com','4981 - 0634','Mitre - 765','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'carlitos','carlitos@gmail.com','4653 - 5641','9 De Julio - 333','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'carlos001','carlos001@gmail.com','4653 - 5641','Mitre - 648 ','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'agus','agus@gmail.com','4981 - 0634','Corrales Viejos - 254','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'ana','ana@gmail.com','4981 - 0634','Corrales Viejos - 90 ','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'user22','carlos22@gmail.com','453 - 1175','Florida - 253 - 11','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'user23','carlos23@gmail.com','4653 - 5641','C Larralde - 919','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'carl','carl05@gmail.com','4658 - 5148','9 De Julio - 444','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'anme','asd12@gmail.com','4981 - 0634','Sarratea 540','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'mailto','mail@gmail.com','4658 - 5148','9 De Julio - 380','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'
EXEC spAgregarUsuario 'char','chars@gmail.com','453 - 1175','9 De Julio - 23','$2a$12$5t5a4U4soRQ9U685Is.wC.G/MIcq7XGPHVxV/Akt2eyTWFOWU616u'

EXEC spAgregarCategoria 'Electrónicos', 'Dispositivos electrónicos y accesorios'
EXEC spAgregarCategoria 'Ropa', 'Ropa para hombres, mujeres y niños'
EXEC spAgregarCategoria 'Electromésticos', 'Electrodomésticos para el hogar'
EXEC spAgregarCategoria 'Deportes', 'Equipos y ropa deportiva'
EXEC spAgregarCategoria 'Libros', 'Libros de diferentes géneros'
EXEC spAgregarCategoria 'Joyería', 'Joyas y accesorios'
EXEC spAgregarCategoria 'Juguetes', 'Juguetes para niños de todas las edades'
EXEC spAgregarCategoria 'Hogar', 'Muebles y decoración para el hogar'
EXEC spAgregarCategoria 'Salud y Belleza', 'Productos de cuidado personal y belleza'
EXEC spAgregarCategoria 'Automotriz', 'Repuestos y accesorios para automóviles'
EXEC spAgregarCategoria 'Electrodomésticos de Cocina', 'Electrodomésticos para la cocina y utensilios'
EXEC spAgregarCategoria 'Electrónica de Consumo', 'Productos electrónicos para el consumidor'
EXEC spAgregarCategoria 'Moda Infantil', 'Ropa y accesorios para niños'
EXEC spAgregarCategoria 'Muebles de Exterior', 'Muebles para espacios al aire libre'
EXEC spAgregarCategoria 'Arte y Manualidades', 'Materiales y herramientas para arte y manualidades'
EXEC spAgregarCategoria 'Electrónicos Vintage', 'Productos electrónicos antiguos y coleccionables'
EXEC spAgregarCategoria 'Jardinería', 'Herramientas y suministros de jardinería'
EXEC spAgregarCategoria 'Electrodomésticos Inteligentes', 'Electrodomésticos con tecnología inteligente'
EXEC spAgregarCategoria 'Fotografía', 'Cámaras y accesorios fotográficos'
EXEC spAgregarCategoria 'Mascotas', 'Productos para cuidado de mascotas'


EXEC spAgregarArticulo 'U0002', 'Televisor LED', 'Televisor LED de 50 pulgadas con resolución 4K', '599.99', 'CA004', '10', '~/images/televisorled.png'
EXEC spAgregarArticulo 'U0001', 'Teléfono Inteligente', 'Teléfono inteligente de última generación con cámara de alta resolución', '799.99', 'CA008', '5', '~/images/telefonointeligente.jpeg'
EXEC spAgregarArticulo 'U0002', 'Laptop', 'Laptop ultradelgada con procesador rápido y pantalla táctil', '999.99', 'CA001', '8', '~/images/laptop.jpg'
EXEC spAgregarArticulo 'U0003', 'Zapatillas para Correr', 'Zapatillas deportivas ideales para correr y hacer ejercicio', '79.99', 'CA007', '15', '~/images/zapatillasparacorrer.jpg'
EXEC spAgregarArticulo 'U0004', 'Cámara DSLR', 'Cámara réflex digital con múltiples funciones y lente intercambiable', '1299.99', 'CA009', '3', '~/images/camaradslr.jpg'
EXEC spAgregarArticulo 'U0005', 'Reloj de Pulsera', 'Reloj de pulsera elegante y resistente al agua', '149.99', 'CA003', '12', '~/images/relojdepulsera.jpg'
EXEC spAgregarArticulo 'U0006', 'Tablet', 'Tablet con pantalla HD y procesador de cuatro núcleos', '199.99', 'CA002', '7', '~/images/tablet.jpg'
EXEC spAgregarArticulo 'U0007', 'Bicicleta de Montaña', 'Bicicleta de montaña con suspensión delantera y frenos de disco', '349.99', 'CA006', '9', '~/images/bicicletademontania.jpg'
EXEC spAgregarArticulo 'U0008', 'Cafetera', 'Cafetera automática con molinillo de café incorporado', '69.99', 'CA005', '11', '~/images/cafetera.jpg'
EXEC spAgregarArticulo 'U0009', 'Altavoces Bluetooth', 'Altavoces inalámbricos Bluetooth con sonido de alta calidad', '49.99', 'CA010', '14', '~/images/altavocesbluetooth.jpg'
EXEC spAgregarArticulo 'U0002', 'Silla de Comedor', 'Silla de comedor de madera con diseño elegante', '89.99', 'CA001', '7', '~/images/silladecomedor.jpg'
EXEC spAgregarArticulo 'U0001', 'Refrigerador', 'Refrigerador de acero inoxidable con dispensador de agua', '799.99', 'CA002', '4', '~/images/refrigerador.jpg'
EXEC spAgregarArticulo 'U0002', 'Zapatos Deportivos', 'Zapatos deportivos para correr y entrenar', '59.99', 'CA003', '12', '~/images/zapatosdeportivos.jpg'
EXEC spAgregarArticulo 'U0003', 'Cámara de Seguridad', 'Cámara de seguridad con visión nocturna y detección de movimiento', '129.99', 'CA004', '8', '~/images/camaradeseguridad.jpg'
EXEC spAgregarArticulo 'U0004', 'Sartén Antiadherente', 'Sartén antiadherente de 10 pulgadas para cocinar', '19.99', 'CA005', '17', '~/images/sartenantiadherente.jpg'
EXEC spAgregarArticulo 'U0005', 'Mochila Escolar', 'Mochila escolar resistente para niños y adolescentes', '29.99', 'CA006', '10', '~/images/mochilaescolar.jpg'
EXEC spAgregarArticulo 'U0006', 'Aspiradora Robótica', 'Aspiradora robótica con mapeo inteligente y control remoto', '249.99', 'CA007', '6', '~/images/aspiradorarobotica.jpg'
EXEC spAgregarArticulo 'U0007', 'Auriculares Inalámbricos', 'Auriculares inalámbricos con cancelación de ruido', '119.99', 'CA008', '9', '~/images/auricularesinalambricos.jpg'
EXEC spAgregarArticulo 'U0008', 'Impresora Multifuncional', 'Impresora multifuncional con escáner y copiadora', '149.99', 'CA009', '5', '~/images/impresoramultifuncional.jpg'
EXEC spAgregarArticulo 'U0009', 'Cepillo de Dientes Eléctrico', 'Cepillo de dientes eléctrico recargable con temporizador', '39.99', 'CA010', '14', '~/images/cepillodedienteselectrico.jpg'
GO

CREATE PROCEDURE agregarTransaccionesRandom
	@nroTransacciones INT
AS
BEGIN
    SET NOCOUNT ON;
	IF (@nroTransacciones <= 0)
	BEGIN
		PRINT 'Ingrese un número positivo.'
		RETURN;
	END

    -- Desactivar trigger que reduce stock
	IF EXISTS (SELECT name FROM sys.triggers WHERE parent_id = OBJECT_ID('Detalle_Transacciones') AND name = 'trReducirStock')
    BEGIN
		EXEC('DISABLE TRIGGER trReducirStock ON Detalle_Transacciones');
	END

    -- Generar transacciones entre 2022 y 2023
    DECLARE @fechaInicio DATE;
    DECLARE @fechaFin DATE;
    DECLARE @nroDias INT
    DECLARE @idInicio INT;
    DECLARE @contar INT

    SELECT @fechaFin = '2023-12-31',
           @fechaInicio = '2022-01-01',
           @nroDias = (1 + DATEDIFF(DAY, @fechaInicio, @fechaFin)),
           @idInicio = (SELECT ISNULL(MAX(ID_Transaccion), 0) FROM Transacciones),
           @contar = 0;

    DBCC CHECKIDENT ('Transacciones', RESEED, @idInicio);
	SET @idInicio = @idInicio + 1;

    WHILE (@contar < @nroTransacciones)
    BEGIN
        INSERT INTO Transacciones(ID_Comprador, Total, Fecha)
        SELECT (SELECT TOP 1 ID_USUARIO FROM Usuarios ORDER BY NEWID()),'0',
            (SELECT DATEADD(DAY, RAND(CHECKSUM(NEWID())) * @nroDias, @fechaInicio));

        SET @contar = @contar + 1;
    END

    -- Generar detalles de transacciones
    DECLARE @maxTran INT;
    DECLARE @idTran INT;
	DECLARE @nroDetalles INT;
    SELECT @maxTran = (SELECT MAX(ID_Transaccion) FROM Transacciones),
           @idTran = @idInicio,
		   @nroDetalles = @nroTransacciones * 5,
           @contar = 0;

    WHILE (@contar < @nroDetalles)
    BEGIN
        DECLARE @idArticulo CHAR(5);
        SET @idArticulo = (SELECT TOP 1 ID_Articulo FROM Articulos ORDER BY NEWID());

        INSERT INTO Detalle_Transacciones(ID_Transaccion_DT, ID_Articulo_DT, Cantidad, PU)
        SELECT @idTran, @idArticulo, (FLOOR(RAND() * 20) + 1),
            (SELECT Precio_Articulo FROM Articulos WHERE ID_Articulo = @idArticulo);

        SET @contar = @contar + 1;
        IF (@contar % 5 = 0)
        BEGIN
            SET @idTran = @idTran + 1;
        END
    END

    WHILE (@idInicio <= @MaxTran)
    BEGIN
        UPDATE Transacciones
        SET Total = (SELECT SUM(Cantidad * PU) FROM Detalle_Transacciones WHERE ID_Transaccion_DT = @idInicio GROUP BY ID_Transaccion_DT)
        WHERE ID_Transaccion = @idInicio;

        SET @idInicio = @idInicio + 1;
    END

    IF EXISTS (SELECT name FROM sys.triggers WHERE parent_id = OBJECT_ID('Detalle_Transacciones') AND name = 'trReducirStock')
    BEGIN
		EXEC('ENABLE TRIGGER trReducirStock ON Detalle_Transacciones');
    END
END
GO

EXEC agregarTransaccionesRandom 30