
CREATE DATABASE Restaurante;
USE Restaurante;

CREATE TABLE Clientes (
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL,
    Telefono NVARCHAR(20)
);

CREATE TABLE Domiciliarios (
    IdDomiciliario INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL
);

CREATE TABLE Platos (
    IdPlato INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL
);

CREATE TABLE Pedidos (
    IdPedido INT IDENTITY(1,1) PRIMARY KEY,
    IdCliente INT NOT NULL,
    IdDomiciliario INT NOT NULL,
    Direccion NVARCHAR(100),

    CONSTRAINT FK_Pedidos_Clientes 
        FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),

    CONSTRAINT FK_Pedidos_Domiciliarios 
        FOREIGN KEY (IdDomiciliario) REFERENCES Domiciliarios(IdDomiciliario)
);

CREATE TABLE DetallePedido (
    IdDetalle INT IDENTITY(1,1) PRIMARY KEY,
    IdPedido INT NOT NULL,
    IdPlato INT NOT NULL,
    Cantidad INT NOT NULL,

    CONSTRAINT FK_Detalle_Pedidos 
        FOREIGN KEY (IdPedido) REFERENCES Pedidos(IdPedido),

    CONSTRAINT FK_Detalle_Platos 
        FOREIGN KEY (IdPlato) REFERENCES Platos(IdPlato)
);


INSERT INTO Clientes (Nombre, Telefono) VALUES 
('Antonio', '31111111'),
('Alejandra', '32222222'),
('Rogelio', '33333333');


INSERT INTO Domiciliarios (Nombre) VALUES 
('Ruperto'),
('Jorge');


INSERT INTO Platos (Nombre) VALUES 
('Hamburguesa'),
('Pizza');


INSERT INTO Pedidos (IdCliente, IdDomiciliario, Direccion) VALUES 
(1, 1, 'calle 1'),
(2, 2, 'calle 2'),
(3, 1, 'calle 3');


INSERT INTO DetallePedido (IdPedido, IdPlato, Cantidad) VALUES 
(1, 1, 1),
(1, 2, 1),
(2, 2, 3),
(3, 2, 1);
