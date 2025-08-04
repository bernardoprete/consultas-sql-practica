#### TAREA clase 1 AGOSTO   

-- Crear una tabla para etiquetas de los productos (ej de etiquetas: oferta,tecnologia, promociones.). La idea es que sea una realación de muchos a muchos. 
-- Tabla clientes: id, nombre, apellido, email, password, fechaNacimiento (SE BORRO pero esta creada).
  
-- Crear tabla etiqueta 
CREATE TABLE Etiqueta (
  idEtiqueta INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL
);

-- Crear tabla productoEtiqueta que sirve para relacionar muchos a muchos.

CREATE TABLE ProductoEtiqueta (
  idProducto INT,
  idEtiqueta INT,
  PRIMARY KEY (idProducto, idEtiqueta),  -- PK compuesta, que es una unica combinacion que no se repite ya que un prod determinado ej idProd 1 solo puede combinarse una sola vez con una tag particular ejm idTag 2.
  FOREIGN KEY (idProducto) REFERENCES Producto(idProducto),
  FOREIGN KEY (idEtiqueta) REFERENCES Etiqueta(idEtiqueta)
);


--  Insertar Etiquetas
INSERT INTO Etiqueta (nombre) VALUES ('Oferta'), ('Tecnología'), ('Promoción');

-- Asociaciones de productos con etiquetas
-- Coca Cola (idProducto = 1) tiene "Oferta" (idEtiqueta = 1)
INSERT INTO ProductoEtiqueta (idProducto, idEtiqueta) VALUES (1, 1);

-- Pepsi (idProducto = 2) tiene "Promocion" (idEtiqueta = 3)
INSERT INTO ProductoEtiqueta (idProducto, idEtiqueta) VALUES (2, 3);


-- Consultar todas las tablas
select * from etiqueta;
select * from cliente;
select * from producto;
select * from detallePedido;
select * from categoria;
select * from pedido;
select * from productoEtiqueta;


#### Práctica de consultas SQL:

-- Listar título, precio, y descripción de todos los productos.
    
    SELECT  idProducto, nombre AS Titulo, precio, descripcion 
    FROM producto;

-- Listar título, precio, y descripción de todos los productos que pertenezcan a una categoría en especifico.
    
    SELECT idProducto, nombre AS Titulo, precio, descripcion 
    FROM producto 
    WHERE idCategoria = 1; -- Categoria Bebidas
    
-- Listar título, precio, y descripción de todos los productos que posean un precio entre 130 y 240 (adaptar los parámetros de busqueda a los valores de sus columnas).
    
     SELECT idProducto, nombre AS Titulo, precio, descripcion 
     FROM producto 
     WHERE precio BETWEEN '130' AND '240';
     
-- Idem anterior, pero ordenando alfabeticamente por título y luego por precio.
    
    SELECT idProducto, nombre AS Titulo , precio, descripcion 
    FROM producto 
    ORDER BY Titulo ASC; -- Ordenado alfabeticamente
    
	SELECT idProducto, nombre AS Titulo , precio, descripcion 
    FROM producto 
    ORDER BY precio DESC; -- Ordenado por precio del mayor al menor
    
	SELECT idProducto, nombre AS Titulo , precio, descripcion 
    FROM producto 
    ORDER BY precio ASC ;  --  Ordenado por precio del menor al mayor 

-- Listar solamente los 3 productos más económicos.
 
    SELECT  idProducto, nombre AS Titulo, precio 
    FROM producto 
    ORDER BY precio ASC LIMIT 3;
    
    
-- **Funciones de agregación y agrupamiento: No se deben utilizar consultas con JOINs, se recomienda dar un alias a cada resultado de las funciones de agregación.**

    
-- Realizar una consulta que muestre la cantidad de productos que tenemos en nuestra base de datos.
	
    SELECT SUM(stock) AS totalProductos
	FROM Producto;
    
-- Mostrar los valores de: precio más alto, precio más bajo, promedio de precios y la suma total de precios.

    SELECT MAX(precio) AS precioMaximo
    FROM producto;
    
	SELECT MIN(precio) AS precioMinimo
    FROM producto;
    
	SELECT AVG(precio) AS precioPromedio
    FROM producto;
    
	SELECT SUM(precio) AS sumaTotalPrecios
    FROM producto;
    
-- Realizar una consulta que muestre la cantidad de productos que poseen un stock mayor a 0

	SELECT COUNT(*) AS stockProductosMayorCero
    FROM Producto
    WHERE stock > 0;
    
    
-- Realizar una consulta que muestre la cantidad de productos que pertenecen a una categoría especifica.
    
    SELECT idCategoria, COUNT(idCategoria) AS cantidadProducto
    FROM producto 
    WHERE idCategoria = 2;
    
    
-- Realizar una consulta que muestre la cantidad de productos que posee cada categoría.
	SELECT idCategoria, COUNT(idCategoria) AS cantidadProducto
    FROM producto 
    GROUP BY idCategoria; -- Aca te da todos los productos pero si agrego el where ya filtra directamente la categoria , por lo que entiendo que group by no es necesario aca.
     
    
-- En base a la consulta anterior, filtrar por aquellas categorías que posean más de 2 productos.
-- * Agrego algunos productos para hacer la consulta: 
    
    INSERT INTO Producto (nombre, descripcion, idCategoria, stock, precio)
    VALUES 
    ('Agua Mineral', 'Agua sin gas 1.5L', 1, 80, 180.00),
    ('Sprite', 'Gaseosa lima-limón 1.5L', 1, 60, 240.00);
    
SELECT idCategoria , COUNT(idCategoria) AS cantidadProductos
FROM Producto
GROUP BY idCategoria
HAVING COUNT(*) > 2;


-- Realizar una consulta que muestre la sumatoria de los precios de los productos agrupado por categoria y ordenar de mayor a menor (para poder identificar cuales son las categorías que mayores valores tienen.).

SELECT idCategoria, SUM(precio) AS sumatoriaPrecios
FROM producto
GROUP BY idCategoria 
ORDER BY sumatoriaPrecios DESC;

-- Realizar una consulta que muestre el precio promedio de los productos por categoría, ordenar de menor a mayor.

SELECT idCategoria, AVG(precio) AS promedioPrecios
FROM producto
GROUP BY idCategoria 
ORDER BY promedioPrecios ASC;

-- Realizar una consulta que muestre la cantidad de pedidos que tiene cada cliente, ordenar de mayor a menor.

SELECT idCliente , COUNT(idCliente) AS cantidadPedidos
FROM pedido
GROUP BY idCliente
ORDER BY cantidadPedidos DESC;






    
    



    

