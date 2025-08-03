--Crear Base de datos FastFoodDB
CREATE DATABASE FastFoodDB;

--Usar la base de datos creada
USE FastFoodDB;

--Crear tabla Categoría
CREATE TABLE Categoria(
  CategoriaID INT PRIMARY KEY IDENTITY,
  Nombre NVARCHAR(100) NOT NULL
);

--Crear tabla Producto
CREATE TABLE Producto(
ProductoID INT PRIMARY KEY IDENTITY,
Nombre NVARCHAR(100) NOT NULL,
Precio DECIMAL(10,2) NOT NULL,
CategoriaID INT,
FOREIGN KEY(CategoriaID) REFERENCES Categoria(CategoriaID)
);

--Creo tabla OrigenOrden
CREATE TABLE OrigenOrden(
OrigenID INT PRIMARY KEY IDENTITY,
Descripcion NVARCHAR(150) NOT NULL
);


--Creo tabla Clientes
CREATE TABLE Clientes(
ClienteID INT PRIMARY KEY IDENTITY,
Nombre NVARCHAR(100) NOT NULL,
Direccion NVARCHAR(200)
);

--Creo tabla Mensajeros
CREATE TABLE Mensajeros(
MensajeroID INT PRIMARY KEY IDENTITY,
Nombre NVARCHAR(150) NOT NULL,
EsExterno BIT NOT NULL
);

--Creo tabla Tipo de Pago
CREATE TABLE TipoPago(
TipoPagoID INT PRIMARY KEY IDENTITY,
Descripcion NVARCHAR(150) NOT NULL
);

--Creo tabla Sucursales
CREATE TABLE Sucursal(
SucursalID INT PRIMARY KEY IDENTITY,
Nombre NVARCHAR(150) NOT NULL,
Direccion NVARCHAR(300)
);

--Creo tabla Empleados
CREATE TABLE Empleados(
EmpleadoID INT PRIMARY KEY IDENTITY,
Nombre NVARCHAR(100) NOT NULL,
Posicion NVARCHAR(200),
Departamento NVARCHAR(200),
SucursalID INT,
Rol NVARCHAR(200) NOT NULL,
FOREIGN KEY(SucursalID) REFERENCES Sucursal(SucursalID)
);

--Creo tabla Ordenes
CREATE TABLE Ordenes(
OrdenID INT PRIMARY KEY IDENTITY,
ClienteID INT,
EmpleadoID INT,
SucursalID INT,
MensajeroID INT,
TipoPagoID INT,
OrigenID INT,
HorarioVenta NVARCHAR(50),
TotalCompra DECIMAL(10,2) NOT NULL,
KilometrosRecorrer DECIMAL(10,2),
FechaDespacho DATETIME,
FechaEntrega DATETIME,
FechaOrdenTomada DATETIME,
FechaOrdenLista DATETIME,
FOREIGN KEY(ClienteID) REFERENCES Clientes(ClienteID),
FOREIGN KEY(EmpleadoID) REFERENCES Empleados(EmpleadoID),
FOREIGN KEY(SucursalID) REFERENCES Sucursal(SucursalID),
FOREIGN KEY(MensajeroID) REFERENCES Mensajeros(MensajeroID),
FOREIGN KEY(TipoPagoID) REFERENCES TipoPago(TipoPagoID),
FOREIGN KEY(OrigenID) REFERENCES OrigenOrden(OrigenID)
);

--Creo tabla DetalleOrdenes
CREATE TABLE DetalleOrdenes(
OrdenID INT,
ProductoID INT,
Cantidad INT NOT NULL,
Precio DECIMAL(10,2) NOT NULL,
PRIMARY KEY(OrdenID, ProductoID),
FOREIGN KEY(OrdenID) REFERENCES Ordenes(OrdenID),
FOREIGN KEY(ProductoID) REFERENCES Producto(ProductoID)
);

--Creo Diagrama en SQL.
