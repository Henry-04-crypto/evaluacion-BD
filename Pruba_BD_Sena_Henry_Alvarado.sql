CREATE DATABASE tienda_comida_mascotas;

USE tienda_comida_mascotas;

CREATE TABLE Direccion (
    direccion_id INT AUTO_INCREMENT PRIMARY KEY,
    calle VARCHAR(100),
    ciudad VARCHAR(50),
    departamento VARCHAR(50),
    pais VARCHAR(50)
);

CREATE TABLE Categoria (
    categoria_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT
);

CREATE TABLE Marca (
    marca_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT
);

CREATE TABLE Proveedor (
    proveedor_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(200)
);

CREATE TABLE Cliente (
    cliente_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion_id INT NOT NULL,
    FOREIGN KEY (direccion_id) REFERENCES Direccion (direccion_id)
);

CREATE TABLE Producto (
    producto_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT,
    precio DECIMAL(10,2),
    stock INT,
    categoria_id INT NOT NULL,
    marca_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES Categoria (categoria_id),
    FOREIGN KEY (marca_id) REFERENCES Marca (marca_id)
);

CREATE TABLE Pedido (
    pedido_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha_pedido DATETIME,
    estado VARCHAR(20),
    total DECIMAL(10,2),
    direccion_envio_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES Cliente (cliente_id),
    FOREIGN KEY (direccion_envio_id) REFERENCES Direccion (direccion_id)
);

CREATE TABLE Detalle_Pedido (
    detalle_id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    descuento DECIMAL(10,2),
    FOREIGN KEY (pedido_id) REFERENCES Pedido (pedido_id),
    FOREIGN KEY (producto_id) REFERENCES Producto (producto_id)
);

CREATE TABLE Producto_Proveedor (
    producto_id INT,
    proveedor_id INT,
    precio_compra DECIMAL(10,2),
    fecha_suministro DATE,
    PRIMARY KEY (producto_id, proveedor_id),
    FOREIGN KEY (producto_id) REFERENCES Producto (producto_id),
    FOREIGN KEY (proveedor_id) REFERENCES Proveedor (proveedor_id)
);

CREATE TABLE Inventario (
    inventario_id INT AUTO_INCREMENT PRIMARY KEY,
    producto_id INT NOT NULL UNIQUE,
    cantidad_disponible INT,
    ubicacion VARCHAR(50),
    fecha_actualizacion DATETIME,
    FOREIGN KEY (producto_id) REFERENCES Producto (producto_id)
);


INSERT INTO Categoria (categoria_id, nombre, descripcion) VALUES
    (1, 'Alimento', 'Categoria principal de productos alimenticios');

INSERT INTO Marca (marca_id, nombre, descripcion) VALUES
    (1, 'Mascota Feliz', 'Marca generica para productos del catalogo');

INSERT INTO Producto (nombre, descripcion, precio, stock, categoria_id, marca_id) VALUES
    ('Concentrado adulto perro', 'Alimento seco para perros adultos', 85000.00, 30, 1, 1),
    ('Concentrado gato castrado', 'Alimento seco para gatos castrados', 72000.00, 25, 1, 1),
    ('Snacks dentales', 'Premios crocantes para higiene dental', 18000.00, 40, 1, 1),
    ('Shampoo neutro', 'Shampoo suave para pieles sensibles', 24000.00, 20, 1, 1),
    ('Pelota interactiva', 'Juguete resistente para juego activo', 15000.00, 35, 1, 1);


SELECT COUNT(*) AS total_productos
FROM Producto;

SELECT nombre, precio, stock
FROM Producto
ORDER BY producto_id;

