-------------------------------Ejercicios--------------------------------------------------
--Para cada ejercicio: predice la granularidad y número de filas, 
--escribe SQL en mis_consultas.sql, ejecuta en DBeaver, contrasta y explica el resultado. 
--Los ejemplos no necesitan JOIN, HAVING ni CTE.
--=======================================================================================--

--A · CASE por fila (20 min, parejas)
--A1. Etiqueta binaria
--Etiqueta cada pedido como Pagado o No pagado. Muestra ID, estado y etiqueta.

--Pista: CASE WHEN estado = ... THEN ... ELSE ... END.

SELECT order_id, order_status,
CASE WHEN order_status = 'paid' THEN 'Pagado'
ELSE 'No pagado'
END AS etiqueta
FROM orders;

--A2. Tres tramos
--Clasifica importe: Alto (>=100), Medio (>=60 y <100), Bajo (<60).

--Pista: Empieza por el umbral mayor.

SELECT order_id, amount,
CASE WHEN amount >= 100 THEN 'Alto'
WHEN amount >= 60 THEN 'Medio'
ELSE 'Bajo'
END AS tramo
FROM orders;


--A3. Prioridad compuesta
--Marca Revisar si el pedido está pendiente y vale al menos 60 euros; Resto si no.

--Pista: Combina condiciones dentro de WHEN con AND.

SELECT order_id, order_status, amount,
CASE WHEN order_status = 'pending'
AND amount >= 60
THEN 'Revisar'
ELSE 'Resto'
END AS prioridad
FROM orders;

--A4. Ausencias
--Etiqueta clientes Sin correo o Con correo.

--Pista: IS NULL, no = NULL.

SELECT customer_id, email,
CASE WHEN email IS NULL THEN 'Sin correo'
ELSE 'Con correo'
END AS etiqueta_correo
FROM customers;


--B · Agregación condicional (30 min, guiada e individual)
--B1. Bandera numérica
--Devuelve una columna es_pagado con 1 si está pagado y 0 si no. Mantén una fila por pedido.

SELECT order_id, order_status,
CASE WHEN order_status = 'paid' THEN 1
ELSE 0
END AS es_pagado
FROM orders;

--B2. Importe condicionado
--Devuelve amount y venta_pagada: el importe si está pagado, 0 si no.
--Pista: THEN amount, no THEN 1.

SELECT order_id, amount,
CASE WHEN order_status = 'paid' THEN amount
ELSE 0
END AS venta_pagada
FROM orders;

--B3. Sumar banderas
--En una sola fila, cuenta todos los pedidos y los pagados sumando banderas.
--Pista: SUM(CASE ... END) y COUNT(*).

SELECT COUNT(*) AS total_pedidos, 
SUM(CASE WHEN order_status = 'paid' THEN 1
ELSE 0
END) AS pedidos_pagados
FROM orders;


--B4. Contar sin sumar
--Cuenta los pedidos pagados usando COUNT y CASE. Compara con COUNT de una bandera 1/0.
--Pista: COUNT ignora NULL, pero cuenta ceros.

SELECT COUNT(CASE WHEN order_status = 'paid' 
THEN 1 END) AS pedidos_pagados,
COUNT(CASE WHEN order_status = 'paid' 
THEN 1
ELSE 0
END) AS cuenta_todos
FROM orders;


--B5. Sumar importes
--Calcula en una fila ventas pagadas e importe pendiente.
--Pista: Dos SUM con condiciones diferentes; ELSE 0.

SELECT SUM(CASE WHEN order_status = 'paid' 
THEN amount
ELSE 0
END) AS ventas_pagadas,
SUM(CASE WHEN order_status = 'pending' 
THEN amount
ELSE 0
END) AS importe_pendiente
FROM orders;

--B6. Media condicionada
--Compara ticket medio pagado con la media que incluye ceros de los no pagados. Explica denominadores.
--Pista: AVG ignora NULL; no ignores los ceros en la segunda expresión.

SELECT AVG(CASE WHEN order_status = 'paid' 
THEN amount END) AS ticket_medio_pagado,
AVG(CASE WHEN order_status = 'paid' 
THEN amount
ELSE 0
END) AS media_incluyendo_ceros
FROM orders;


