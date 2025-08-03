# Proyecto-Descubriendo-la-Base-de-Datos-de-Fast-Food
# FastFoodDB – Modelado y Gestión Estratégica de Base de Datos para Comida Rápida

---

## Descripción general

FastFoodDB es una base de datos relacional diseñada en SQL para modelar y analizar las operaciones de una empresa de comida rápida. El proyecto abarca la creación, estructuración, inserción de datos, consultas analíticas, y recomendaciones estratégicas para la optimización del negocio.

---

## Objetivos del proyecto

- Representar relaciones clave del negocio mediante modelado relacional.
- Garantizar integridad referencial con claves primarias y foráneas.
- Aplicar funciones analíticas para obtener insights operativos.
- Proponer estrategias basadas en datos para mejorar el rendimiento.

---

## Diseño de la Base de Datos

**Tablas creadas:**
- Categoría
- Producto
- OrigenOrden
- Clientes
- Mensajeros
- TipoPago
- Sucursales
- Empleados
- Ordenes
- DetalleOrdenes

**Relaciones clave:**
- Producto → Categoría
- Ordenes → Clientes, Empleados, Sucursales, Mensajeros, TipoPago
- DetalleOrdenes → Ordenes, Producto
- Sucursales → Empleados

---

## Operaciones realizadas

### Inserción de datos
Registros cargados en todas las tablas principales, representando:
- 10 categorías, sucursales y clientes
- Productos variados con precios y categorías
- Empleados, métodos de pago, mensajeros, órdenes y detalles

### Actualizaciones estratégicas
- Incremento de precios en productos de comida rápida
- Reasignación de posiciones: “Cocina” → “Chef”
- Ajuste de dirección en sucursal principal

### Eliminaciones controladas
- Orden eliminada con su detalle correspondiente
- Intento de borrar productos con restricción referencial
- Depuración de empleados en sucursales cerradas

---

## Consultas Analíticas

### Métricas clave del negocio:
- **SUM()**: Ventas globales, ingresos por método de pago y canal de venta  
- **AVG()**: Precio promedio por categoría, productos por orden, ingresos mensuales  
- **MIN/MAX()**: Valor mínimo/máximo por sucursal, franja horaria más rentable  
- **JOINs y UNIONs**: Composición de órdenes, relación empleados-sucursales, productos sin categoría

### Descubrimientos destacados:
1. Flujo de ingresos estable con variabilidad por sucursal
2. Productos premium con precios superiores → oportunidad de segmentación
3. Ventas en línea generan mayores ingresos → priorización digital
4. Sucursales rentables ubicadas estratégicamente
5. Logística de entrega uniforme y bien estructurada
6. Picos de venta mensuales → estacionalidad confirmada

---

## Recomendaciones Estratégicas

- **Precio dinámico por categoría**: Ajustar según demanda y competencia
- **Fidelización y visibilidad digital**: Potenciar el canal online
- **Evaluación de sucursales**: Optimizar puntos con menor facturación
- **Logística inteligente**: Mejorar rutas y eficiencia operativa
- **Análisis estacional anticipado**: Preparar campañas según comportamiento mensual

---

## Estructura del Repositorio

- `informe_fastfood.txt` – Documento narrativo completo del proyecto
- `modelo_relacional.png` – Imagen del esquema de base de datos
- `datos_fastfood.csv` – Archivo con datos de ejemplo
- `consultas.sql` – Script con las consultas analíticas
- `README.md` – Documento de presentación (este archivo)

---

## Tecnologías utilizadas

- **SQL** – Modelado y consulta de datos
- **Funciones Agregadas** – SUM, AVG, MIN, MAX, COUNT
- **JOINs y Subqueries** – Para análisis multidimensional
- **Modelado relacional** – Normalización y consistencia

---

## Sobre mí

Soy Nati, analista de datos apasionada por combinar rigor técnico con narrativa profesional. Me especializo en traducir estructuras complejas en soluciones claras y accesibles para impulsar decisiones efectivas.

> _“Cada dato cuenta una historia, y yo me encargo de que se escuche con precisión y propósito.”_

📩 *Contacto:* rominaparrapoma@gmail.com  
🌐 *LinkedIn:* www.linkedin.com/in/nataliaparrapoma

---
