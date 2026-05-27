
-- CONSULTAS SQL
-- EJERCICIO 1
-- Mostrar:
-- producto
-- categoria
-- subcategoria

SELECT
    p.nombre AS producto,
    c.nombre AS categoria,
    s.nombre AS subcategoria

FROM productos p

INNER JOIN subcategorias s
    ON p.id_subcategoria = s.id_subcategoria

INNER JOIN categorias c
    ON s.id_categoria = c.id_categoria

ORDER BY p.fecha_registro DESC;

-- EJERCICIO 2
-- Mostrar:
-- cliente
-- administrador
-- total
-- fecha


SELECT
    cl.nombre AS cliente,
    a.nombre AS administrador,
    v.total AS total,
    v.fecha AS fecha

FROM ventas v

INNER JOIN clientes cl
    ON v.id_cliente = cl.id_cliente

INNER JOIN administradores a
    ON v.id_admin = a.id_admin

ORDER BY v.fecha DESC;

-- EJERCICIO 3
-- Detalle de la venta #1

SELECT
    p.nombre AS producto,
    dv.cantidad AS cantidad,
    dv.precio_unitario AS precio_unitario,
    dv.subtotal AS subtotal

FROM detalle_venta dv

INNER JOIN productos p
    ON dv.id_producto = p.id_producto

WHERE dv.id_venta = 1;

-- EJERCICIO 4
-- Mostrar:
-- producto
-- proveedor
-- nit

SELECT
    p.nombre AS producto,
    pr.nombre AS proveedor,
    pr.nit AS nit

FROM productos p

INNER JOIN proveedores pr
    ON p.id_proveedor = pr.id_proveedor;

-- EJERCICIO 5
-- Total vendido por categoria

SELECT
    c.nombre AS categoria,
    SUM(dv.subtotal) AS total_vendido

FROM detalle_venta dv

INNER JOIN productos p
    ON dv.id_producto = p.id_producto

INNER JOIN subcategorias s
    ON p.id_subcategoria = s.id_subcategoria

INNER JOIN categorias c
    ON s.id_categoria = c.id_categoria

GROUP BY c.nombre;