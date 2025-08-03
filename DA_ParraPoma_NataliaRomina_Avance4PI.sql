--Avance 4: Resolucion de Consultas

USE FastFoodDB;

--Uso de JOINS Y UNION

--Pregunta: ¿Cómo puedo obtener una lista de todos los productos junto con sus categorías?
SELECT 
      P.Nombre AS NombreProducto,
      C.Nombre AS NombreCategoria
FROM Producto AS P JOIN Categoria AS C
ON P.CategoriaID = C.CategoriaID;


--Pregunta: ¿Cómo puedo saber a qué sucursal está asignado cada empleado?
SELECT 
      E.Nombre AS Empleado,
	  E.Posicion ,
	  S.Nombre AS NombreSucursal
	FROM Empleados AS E JOIN Sucursal AS S
	ON E.SucursalID = S.SucursalID;


--Pregunta: ¿Existen productos que no tienen una categoría asignada?
SELECT
      P.Nombre AS Producto,
	  C.Nombre AS Categoria
	FROM Producto AS P LEFT JOIN Categoria AS C
	ON P.CategoriaID = C.CategoriaID;


/*Pregunta: ¿Cómo puedo obtener un detalle completo de las órdenes, incluyendo el Nombre del cliente, 
Nombre del empleado que tomó la orden, y Nombre del mensajero que la entregó?*/
SELECT 
      O.OrdenID AS OrdenCompra,
	  C.Nombre AS NombreCliente,
	  D.Cantidad AS CantidadProducto,
	  D.Precio AS PrecioUnitario,
	  O.TotalCompra AS TotalVenta,
	  E.Nombre AS NombreEmpleado,
	  M.Nombre AS NombreMensajero
	FROM Ordenes AS O JOIN Clientes AS C
	ON O.ClienteID = C.ClienteID 
	   INNER JOIN DetalleOrdenes AS D
	        ON O.OrdenID = D.OrdenID 
			    INNER JOIN Empleados AS E
				    ON O.EmpleadoID = E.EmpleadoID
					    INNER JOIN Mensajeros AS M
						    ON O.MensajeroID = M.MensajeroID; /*No hay informacion completa sobre todas las compras cargadas en la tabla DetalleOrdenes
							                                      por lo que aparecen solo los registros de la Orden 1*/



--Pregunta: ¿Cuántos artículos correspondientes a cada Categoría de Productos se han vendido en cada sucursal?

SELECT
      O.OrdenID,
	  D.Cantidad AS UnidadesProducto,
	  P.CategoriaID,
	  S.Nombre AS Sucursal
   FROM Ordenes AS O JOIN DetalleOrdenes AS D
     ON O.OrdenID = D.OrdenID 
	     INNER JOIN Producto AS P
		    ON D.ProductoID = P.ProductoID 
			     INNER JOIN Sucursal AS S
				    ON O.SucursalID = S.SucursalID;