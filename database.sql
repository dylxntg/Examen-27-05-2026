CREATE DATABASE evaluacion_sql;
USE evaluacion_sql;

-- DROP DATABaSE evaluacion_sql;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL
);


CREATE TABLE administradores (
    id_admin INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL
);


CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL
);


CREATE TABLE subcategorias (
    id_subcategoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,

    FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);


CREATE TABLE proveedores (
    id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    nit VARCHAR(50) NOT NULL
);


CREATE TABLE productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    fecha_registro DATE NOT NULL,
    id_subcategoria INT NOT NULL,
    id_proveedor INT NOT NULL,

    FOREIGN KEY (id_subcategoria)
        REFERENCES subcategorias(id_subcategoria),

    FOREIGN KEY (id_proveedor)
        REFERENCES proveedores(id_proveedor)
);


CREATE TABLE ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_admin INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    FOREIGN KEY (id_admin)
        REFERENCES administradores(id_admin)
);


CREATE TABLE detalle_venta (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (id_venta)
        REFERENCES ventas(id_venta),

    FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
);

-- INSERTAR DATOS
-- CATEGORIAS

INSERT INTO categorias (nombre)
VALUES
('Tecnologia'),
('Hogar');

-- SUBCATEGORIAS

INSERT INTO subcategorias (nombre, id_categoria)
VALUES
('Audio', 1),
('Computadores', 1),
('Cocina', 2);

-- PROVEEDORES

INSERT INTO proveedores (nombre, nit)
VALUES
('Sony Colombia', '900123456'),
('Oster Colombia', '800456789');

-- PRODUCTOS

INSERT INTO productos
(nombre, precio, fecha_registro, id_subcategoria, id_proveedor)
VALUES
('Audifonos Sony', 250000, '2026-05-20', 1, 1),
('Laptop Lenovo', 3200000, '2026-05-22', 2, 1),
('Licuadora Oster', 180000, '2026-05-25', 3, 2);

-- CLIENTES

INSERT INTO clientes (nombre, correo)
VALUES
('Juan Perez', 'juan@gmail.com'),
('Maria Lopez', 'maria@gmail.com');

-- ADMINISTRADORES

INSERT INTO administradores (nombre)
VALUES
('Carlos Admin'),
('Laura Admin');

-- VENTAS

INSERT INTO ventas
(id_cliente, id_admin, fecha, total)
VALUES
(1, 1, '2026-05-26', 3430000),
(2, 2, '2026-05-27', 180000);

-- DETALLE VENTA

INSERT INTO detalle_venta
(id_venta, id_producto, cantidad, precio_unitario, subtotal)
VALUES
(1, 1, 1, 250000, 250000),
(1, 2, 1, 3200000, 3200000),
(2, 3, 1, 180000, 180000);
