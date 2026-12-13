# Proyecto Capstone: Análisis Exploratorio de Datos (EDA) en PostgreSQL
**Autor:** Lara Medina  
**Rol objetivo:** Data Science  
**Herramientas:** PostgreSQL 16, pgAdmin 4, SQL estándar  

---

## 1. Descripción del Proyecto
Este proyecto simula el flujo transaccional de una plataforma de e-commerce y delivery (estilo Instacart). El objetivo es modelar una base de datos relacional normalizada, realizar la limpieza de datos y extraer indicadores clave de rendimiento (KPIs) para la toma de decisiones comerciales.

 ### Contexto y preguntas de negocio
 Instacart busca optimizar el cross-selling (recomendar productos complementarios) y entender el comportamiento de compra de sus usuarios:

 * **¿Quiénes son los clientes con mayor valor de compra acumulado?
 * **¿Cómo evoluciona el volumen de ventas mes a mes?
 * **¿Qué productos tienen baja rotación y están ocupando espacio de catálogo sin generar ingresos?
 * **¿Cuáles son los artículos más pedidos dentro de cada departamento/categoría?
 * **¿Qué productos suelen comprarse juntos en un mismo pedido?


## 2. Modelo de Datos y Arquitectura
El esquema relacional cuenta con 4 entidades vinculadas mediante restricciones de clave foránea e integridad referencial:

* **`clientes`**: Información demográfica, fecha de alta y segmentación (`Regular`, `Nuevo`, `Premium`).
* **`productos`**: Catálogo por departamento y precios unitarios.
* **`pedidos`**: Registro de transacciones con fecha y estado.
* **`detalle_pedidos`**: Ítems y cantidades asociadas a cada pedido (canasta de compra).

---

## 3. Limpieza y Tratamiento de Datos (`limpieza.sql`)
* **Tratamiento de valores nulos:** Se detectaron registros sin precio en el catálogo (por ejemplo, *Té Verde Orgánico*). Se aplicó la función `COALESCE(precio, 1800.00)` para imputar el valor de mercado sin interrumpir los cálculos financieros.
* **Validaciones de integridad:**
  * Control de emails duplicados mediante `GROUP BY` y `HAVING`.
  * Verificación de consistencia de cantidades (`cantidad > 0`).

---

## 4. Principales Insights y Métricas (`analisis.sql`)
1. **Facturación y Ticket Promedio:** Cálculo de ingresos totales y ticket medio por pedido utilizando Common Table Expressions (`WITH`).
2. **Ranking de Productos:** Implementación de la función de ventana `DENSE_RANK() OVER (ORDER BY SUM(...) DESC)` para identificar los productos líderes en ventas sin saltear posiciones.
3. **Comportamiento del Cliente (LTV):** Segmentación por volumen de pedidos y gasto acumulado para identificar a los clientes con mayor retorno.
4. **Running Total:** Seguimiento de la evolución acumulada de ingresos a lo largo del tiempo con `SUM() OVER (ORDER BY fecha_pedido)`.

---

## 5. Instrucciones para Reproducir el Proyecto
1. Clonar este repositorio o descargar los archivos `.sql`.
2. Crear una base de datos en PostgreSQL llamada `capstone_project`.
3. Ejecutar los scripts en el siguiente orden estricto:
   1. `estructura.sql`
   2. `limpieza.sql`
   3. `analisis.sql`
