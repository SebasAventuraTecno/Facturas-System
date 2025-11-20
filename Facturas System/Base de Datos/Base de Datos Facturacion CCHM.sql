
--crear base de datos

create database Facturacion
go
use Facturacion
go

--crear tablas
--Cliente= Id, Nombre, telefono y direccion
--Factura= idfactura, fecha, cajero, cliente
--DetallFactura= idfactura, articulo, precioarticulo, cantidad, subtotal

--Tabla de clientes

create table Cliente
(
id int primary key identity(100,100), --100 -1-2-3-4
Nombre varchar(50) not null, --Campo Obligatorio
Telefono varchar(10) null,
Direccion varchar(100)
)

create table Factura
(
id int identity(1,1), --llave primaria
fecha datetime default getdate(),
cajero varchar(50) not null,
idcliente int,
CONSTRAINT FK_IDCLIENTE FOREIGN KEY (idcliente) REFERENCES Cliente(id),
CONSTRAINT PK_ID PRIMARY KEY (id)

)
create table DetalleFactura
(
id int,
articulo varchar(100),
precio decimal(12,8) not null default 1,
cantidad int not null default 1,
subtotal decimal(12,8) not null Default 1,
CONSTRAINT FK_IDDETALLEFACTURA FOREIGN KEY (id) REFERENCES factura(id),

)