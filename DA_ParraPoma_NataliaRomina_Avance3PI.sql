--Avance 3: Respuesta a Consultas con Funciones de Agregacion.

USE FastFoodDB;

--Pregunta: ¿Cuál es el total de ventas (TotalCompra) a nivel global?
SELECT SUM(TotalCompra) AS TotalVentas
FROM Ordenes; --Nos suma todos los valores de la columna TotalCompra. Otorga un unico valor.

--Pregunta: ¿Cuál es el precio promedio de los productos dentro de cada categoría?
SELECT CategoriaID, AVG(Precio) AS PrecioPromedio
FROM Producto
GROUP BY CategoriaID;--Nos devuelve los promedios de los precios del total de productos dentro de cada categoria.

--Pregunta: ¿Cuál es el valor de la orden mínima y máxima por cada sucursal?
SELECT SucursalID, 
            MIN(TotalCompra) AS OrdenMinima,
            MAX(TotalCompra) AS OrdenMaxima
      FROM Ordenes
      GROUP BY SucursalID;



--Pregunta: ¿Cuál es el mayor número de kilómetros recorridos para una entrega?
SELECT MAX(KilometrosRecorrer) AS MaximoKilometros
FROM Ordenes; 


--Pregunta: ¿Cuál es la cantidad promedio de productos por orden?
SELECT OrdenID, AVG(Cantidad) AS CantidadPromedio
FROM DetalleOrdenes 
GROUP BY OrdenID;


--Pregunta: ¿Cómo se distribuye la Facturación Total del Negocio de acuerdo a los métodos de pago?
SELECT TipoPagoID, SUM(TotalCompra) AS FacturacionTotal
FROM Ordenes 
GROUP BY TipoPagoID;


--Pregunta: ¿Cuál Sucursal tiene el ingreso promedio más alto?
SELECT TOP 3 SucursalID, AVG(TotalCompra) AS IngresoPromedio
FROM Ordenes 
GROUP BY SucursalID
ORDER BY IngresoPromedio DESC; --Al agregar la funcion TOP nos devuelve los tres mayores valores.



--Pregunta: ¿Cuáles son las sucursales que han generado ventas totales por encima de $ 1000?
SELECT SucursalID, SUM(TotalCompra) AS VentasTotales
FROM Ordenes
GROUP BY SucursalID
HAVING SUM(TotalCompra)>1000;



--Pregunta: ¿Cómo se comparan las ventas promedio antes y después del 1 de julio de 2023?
SELECT (SELECT AVG(TotalCompra)
           FROM Ordenes
           WHERE FechaOrdenTomada< '2023-07-01') AS VentasPromedioAntesJulio,
       (SELECT AVG(TotalCompra) 
           FROM Ordenes
           WHERE FechaOrdenTomada>= '2023-07-01')AS VentasPromedioDespuesJulio;



/*Pregunta: ¿Durante qué horario del día (mañana, tarde, noche) se registra la mayor cantidad de ventas, 
cuál es el ingreso promedio de estas ventas, y cuál ha sido el importe máximo alcanzado por una orden en dicha jornada?*/

SELECT  HorarioVenta, 
          COUNT(OrdenID) AS TotalVentas,
          AVG(TotalCompra) AS PromedioVentas,
          MAX(TotalCompra) AS ImporteMaximo
         FROM Ordenes
         GROUP BY HorarioVenta;


