# 🚀 Ecommify: Arquitectura de Persistencia Políglota Híbrida para Comercio Electrónico

## 📖 Descripción General

**Ecommify** es una plataforma de comercio electrónico diseñada para abordar las necesidades de rendimiento, escalabilidad y consistencia de un entorno empresarial moderno.

El proyecto utiliza una arquitectura de **Persistencia Políglota Híbrida**, donde cada motor de base de datos es seleccionado según las características específicas de la carga de trabajo que debe soportar.

A partir del dataset real de **Olist E-commerce**, la solución divide las operaciones en dos dominios claramente diferenciados:

### 🔍 Momento de Exploración (Read Intensive)

Optimizado para consultas masivas y navegación de catálogo.

* Búsqueda rápida de productos.
* Filtrado avanzado.
* Recomendaciones y exploración.
* Latencias ultra bajas.

### 💳 Momento Transaccional (Write Intensive)

Diseñado para operaciones críticas del negocio.

* Gestión de pagos.
* Control de inventario.
* Procesamiento de órdenes.
* Seguimiento logístico.
* Integridad y consistencia de datos.

---

# 🏗️ Arquitectura del Sistema

La solución adopta un modelo de **Persistencia Políglota con Acoplamiento Débil**, evitando dependencias rígidas entre motores de almacenamiento.

En lugar de relaciones físicas entre bases de datos, la consistencia se mantiene mediante:

* Referencias lógicas.
* Servicios de aplicación.
* Sincronización controlada por dominio.

Esto permite escalar cada componente de forma independiente según sus necesidades de carga.

---

# 🛠️ Stack Tecnológico

## PostgreSQL (Supabase) – Núcleo Transaccional

Modelo orientado a consistencia (**CP** dentro del teorema CAP).

### Características implementadas

* Tipos avanzados:

  * `TSRANGE` para gestión temporal y logística.
  * `JSONB` para auditoría y almacenamiento semiestructurado.
* Integración con **PostGIS** para cálculos geoespaciales.
* Índices especializados para consultas analíticas y operacionales.
* Garantías ACID para operaciones financieras.

### Casos de uso

* Órdenes de compra.
* Pagos.
* Inventario.
* Seguimiento logístico.
* Auditorías.

---

## MongoDB Atlas – Catálogo e Interacción

Modelo orientado a disponibilidad (**AP** dentro del teorema CAP).

### Patrones NoSQL utilizados

* **Embedding Pattern**
* **Extended Reference Pattern**

### Estrategias de optimización

* Eliminación de JOINs costosos.
* Desnormalización controlada.
* Índices compuestos siguiendo la regla:

**ESR (Equality → Sort → Range)**

### Casos de uso

* Catálogo de productos.
* Búsquedas.
* Navegación.
* Reseñas.
* Interacciones de usuarios.

---

# 📊 Resultados y Métricas de Rendimiento

Las optimizaciones realizadas fueron validadas mediante pruebas empíricas sobre el dataset de Olist.

| Métrica                           | Resultado    | Impacto                                     |
| --------------------------------- | ------------ | ------------------------------------------- |
| Velocidad de navegación (MongoDB) | **+78.12%**  | Reducción de 32 ms a 7 ms                   |
| Escaneo de documentos (MongoDB)   | **-99.93%**  | De 32,340 a solo 20 documentos por consulta |
| Auditoría de pagos (PostgreSQL)   | **0.22 ms**  | Optimización mediante índices GIN           |
| Cálculo logístico (PostgreSQL)    | **40.67 ms** | Reducción desde 208 ms usando `TSRANGE`     |

---

# ⚙️ Instalación y Configuración

## Requisitos

* PostgreSQL / Supabase
* MongoDB Atlas
* Python 3.11+
* Dependencias del proyecto

## Inicialización

Los scripts de configuración se encuentran en:

```bash
/scripts/setup/
```

Estos scripts crean:

* Esquemas PostgreSQL.
* Tipos personalizados.
* Índices especializados.
* Colecciones e índices en MongoDB Atlas.

---

# 🧪 Suite de Pruebas

El repositorio incluye herramientas para validar rendimiento y escalabilidad.

### 1. Prueba de Carga Concurrente

```bash
prueba1_carga_concurrente.py
```

Simula entre 10 y 100 usuarios concurrentes.

### 2. Prueba de Escalabilidad

```bash
prueba2_escalabilidad.py
```

Evalúa el comportamiento del sistema con volúmenes crecientes de datos.

### 3. Pruebas de Consultas Complejas

```bash
prueba3_queries_complejas.py
```

Mide el rendimiento de reportes, agregaciones y consultas analíticas.

---

# 📈 Estrategia de Escalabilidad (10x)

Para soportar un crecimiento significativo del tráfico y volumen de datos, se proponen las siguientes mejoras:

### PgBouncer

Pool de conexiones para PostgreSQL que reduce la sobrecarga de creación y destrucción de conexiones.

### CQRS (Command Query Responsibility Segregation)

Separación entre:

* Escrituras transaccionales.
* Consultas analíticas.

Permite utilizar réplicas de lectura para reportes y dashboards.

### Sharding Horizontal en MongoDB

Distribución de datos entre múltiples nodos para soportar:

* Carritos de compra.
* Actividad de usuarios.
* Catálogos de gran tamaño.

---

# 🎯 Objetivos Alcanzados

✅ Separación efectiva de cargas OLTP y OLAP

✅ Reducción significativa de tiempos de consulta

✅ Eliminación de JOINs costosos en navegación de catálogo

✅ Consistencia fuerte para operaciones financieras

✅ Arquitectura preparada para crecimiento horizontal

---

# 👥 Equipo E07

* **Carlos Alfonso Muñoz Agudelo**
* **Esteban Giovanny Garay Cano**
* **Carlos Sebastián Castillo Silva**
