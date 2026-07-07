
```markdown
# 📊 End-to-End Call Center Analytics Pipeline.

Este repositorio contiene un pipeline de datos moderno de punta a punta (End-to-End) diseñado para la ingesta, transformación, optimización y modelado semántico de métricas operativas de un Call Center masivo. El respectivo Dataset fue extraido de el portal de Kaggle con fines de estudio: 
https://www.kaggle.com/datasets/satvicoder/call-center-data 

El proyecto simula una infraestructura empresarial híbrida utilizando **Python** para la automatización de la ingesta, **Microsoft SQL Server (T-SQL)** para el procesamiento ETL seguro y **Looker (LookML)** para la capa de Business Intelligence.

---

## 📁 Estructura del Proyecto

```text
Proyecto_Call_Center/
├── data/
│   └── Call Center Data.csv         # Dataset original (Métricas operativas)
├── pipeline_python/
│   └── ingesta_staging.py           # Ingesta automatizada con SQLAlchemy y Pandas
├── scripts_sql/
│   ├── 01_creation_tables.sql       # Esquema de Staging y Tablas de Hechos (DDL)
│   ├── 02_etl_transform.sql         # Stored Procedure con transacciones robustas
│   └── 03_analytics_views.sql       # Capa de consumo y vistas lógicas del negocio
├── looker_layer/
│   └── fact_call_center.view.lkml   # Modelado semántico, dimensiones y medidas de BI
└── README.md                        # Documentación maestra del proyecto

```

---

## 🛠️ Stack Tecnológico Utilizado

* **Lenguajes:** Python 3.x, Transact-SQL (T-SQL), LookML.
* **Librerías de Python:** Pandas, SQLAlchemy, OS.
* **Motor de Base de Datos:** Microsoft SQL Server (2016+).
* **Capa de BI:** Looker.

---

## 📐 Flujo de Arquitectura y Componentes

### 1. Ingesta Automatizada (`/pipeline_python`)

El script en Python localiza el conjunto de datos de forma dinámica mediante rutas relativas (`os`). Normaliza los encabezados del archivo plano e inyecta los datos crudos en una zona de aterrizaje (`Staging`) dentro de la base de datos, mitigando fallos por incompatibilidad de formatos al usar tipos de datos tolerantes (`VARCHAR`).

### 2. Procesamiento y Transacciones Robustas (`/scripts_sql`)

* **Integridad de Datos:** Separación de los datos planos en un modelo relacional optimizado (`STG_Call_Center_Raw` y `Fact_Call_Center_Daily`).
* **Garantía ACID:** El Stored Procedure `sp_Transform_Call_Center_Data` encapsula el proceso ETL mediante bloques `BEGIN TRY / BEGIN CATCH` y manejo estricto de transacciones (`BEGIN TRANSACTION / COMMIT / ROLLBACK`). Si una fila se corrompe, el sistema deshace los cambios automáticamente para evitar la contaminación de la base de datos corporativa.
* **Limpieza de Datos Avanzada:**
* Conversión de métricas de texto con caracteres especiales (`%`) a formatos numéricos exactos (`DECIMAL(5,2)`).
* Normalización de cadenas de tiempo (formato `HH:MM:SS`) a segundos puros (`INT`) usando lógica basada en diferencias de tiempo (`DATEDIFF`) para agilizar los cálculos matemáticos en la capa de visualización.



### 3. Capa de Consumo Analítico y BI (`/looker_layer`)

En lugar de conectar las herramientas de visualización de forma directa a las tablas físicas, se implementa una capa semántica gobernada en **LookML**:

* Aislamiento de la lógica de negocio mediante dimensiones calculadas y formateadas.
* Diseño de medidas compuestas avanzadas (`total_incoming_calls`, `promedio_nivel_servicio`, `total_abandoned_calls`) para centralizar las reglas de negocio y garantizar que todos los analistas consuman exactamente la misma métrica unificada.

---

## 🚀 Cómo Ejecutar el Proyecto

1. **Preparar la Base de Datos:** Ejecutar el script `01_creation_tables.sql` en SQL Server para levantar las estructuras de tablas.
2. **Correr la Ingesta:** Ejecutar el archivo `ingesta_staging.py` en Python para cargar el archivo CSV original en el Staging.
3. **Compilar el Motor ETL:** Ejecutar el script `02_etl_transform.sql` para crear el procedimiento almacenado y posteriormente llamarlo mediante:
```sql
EXEC sp_Transform_Call_Center_Data;

```


4. **Desplegar la Vista y Capa Semántica:** Ejecutar `03_analytics_views.sql` en SQL Server y montar los archivos de `/looker_layer` en el IDE de Looker.

---

**Desarrollado con mentalidad de arquitectura de datos moderna y enfoque en rendimiento operativo.**

```