--Consultas Extras

USE FastFoodDB;

--¿Cuál es el tiempo promedio desde el despacho hasta la entrega de los pedidos gestionados por todo el equipo de mensajería?
SELECT AVG(DATEDIFF (MINUTE,FechaDespacho,FechaEntrega)) AS TiempoPromedio
   FROM Ordenes
   GROUP BY MensajeroID; --El Tiempo Promedio medido en minutos es igual para todos los mensajeros del equipo de mensajeria.

--¿Qué canal de ventas genera más ingresos?

SELECT OO.Descripcion AS CanalVenta, SUM(TotalCompra) AS Ingresos
   FROM Ordenes AS O
   INNER JOIN OrigenOrden AS OO ON OO.OrigenID = O.OrigenID
   GROUP BY OO.Descripcion
   ORDER BY Ingresos DESC; --Se muestran los Ingresos Totales en orden decreciente y agrupados por Turnos de Atencion.


--¿Cuál es el nivel de ingreso generado por Empleado?
SELECT E.Nombre AS Empleado,
       SUM(TotalCompra) AS Ingresos
	 FROM Ordenes AS O INNER JOIN Empleados AS E
	  ON O.EmpleadoID = E.EmpleadoID
	  GROUP BY E.Nombre;

--¿Cómo varía la demanda de productos a lo largo del día? 
SELECT O.HorarioVenta AS Turno,
       SUM(D.Cantidad) AS Cantidad
  From Ordenes AS O
INNER JOIN DetalleOrdenes AS D ON O.OrdenID = D.OrdenID
GROUP BY O.HorarioVenta;



--¿Cuál es la tendencia de los ingresos generados en cada periodo mensual?

