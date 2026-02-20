<p align="center">
  <img src="https://img.shields.io/badge/MongoDB-47A248?style=for-the-badge&logo=mongodb&logoColor=white" alt="MongoDB"/>
  <img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker"/>
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white" alt="Jupyter"/>
</p>

# 🔄 MongoDB Replica Set — EDA E-Commerce

Implementación de un **Replica Set de MongoDB** (Primario + 2 Secundarios) usando Docker Compose, con un **Análisis Exploratorio de Datos** completo sobre el dataset Olist de E-Commerce Brasileño, incluyendo 15 consultas CRUD y pipelines de agregación.

## 🎯 Descripción

Este proyecto demuestra:

- **Configuración de Replica Set** con elección automática de primario
- **EDA** con visualizaciones geográficas de 99,441 clientes
- **15 operaciones CRUD** incluyendo lecturas desde nodos secundarios
- **Pipelines de agregación** para analítica de negocio
- **Pruebas de replicación** — escritura en primario, lectura desde secundarios

## 🏗️ Arquitectura

```
                 Red Docker (mongo-network)
    ┌────────────────────────────────────────────────┐
    │                                                │
    │  ┌──────────────┐                              │
    │  │ mongo-primary │◄──── Escrituras + Lecturas  │
    │  │  (Puerto 27020)│     (PyMongo)              │
    │  └──────┬───────┘                              │
    │         │  Replicación                         │
    │    ┌────┴─────┐                                │
    │    ▼          ▼                                │
    │  ┌────────────────┐  ┌────────────────┐        │
    │  │mongo-secondary1 │  │mongo-secondary2│        │
    │  │  (Puerto 27021) │  │  (Puerto 27022)│        │
    │  └────────────────┘  └────────────────┘        │
    │       ▲                    ▲                   │
    │       └── Lecturas Secundarias ─┘              │
    └────────────────────────────────────────────────┘
```

## 🚀 Inicio Rápido

### Requisitos

- [Docker](https://www.docker.com/) y Docker Compose
- Python 3.8+ con `pip`
- [Jupyter Notebook](https://jupyter.org/)

### 1. Iniciar el Clúster

```bash
docker-compose up -d
docker-compose ps  # Verificar que los 3 nodos estén corriendo
```

### 2. Inicializar el Replica Set

```bash
docker exec -it mongo-primary mongosh --eval "load('/docker-entrypoint-initdb.d/init-replica.js')"
```

### 3. Instalar Dependencias Python

```bash
pip install pandas matplotlib seaborn pymongo jupyter numpy
```

### 4. Ejecutar el Notebook

```bash
jupyter notebook EDA_MongoDB_Replicacion.ipynb
```

## 📁 Estructura del Proyecto

```
mongodb-replicaset-ecommerce-eda/
│
├── docker-compose.yml                # Replica Set: 1 primario + 2 secundarios
├── init-replica.js                   # Script de inicialización del Replica Set
│
├── EDA_MongoDB_Replicacion.ipynb     # Notebook principal (EDA + 15 consultas)
├── consultas_crud.py                 # Operaciones CRUD en Python
├── consultas_mongodb.js              # Consultas para MongoDB Shell
│
├── olist_customers_dataset.csv       # 99,441 registros de clientes
├── productos_dataset.csv             # Catálogo de productos
├── ventas_dataset.csv                # 10,000+ transacciones de venta
├── acercadeldataset.md               # Documentación del dataset
│
├── manage_project.sh                 # Script de gestión del clúster
├── LICENSE
└── README.md
```

## 📊 Contenido del Notebook

| Sección | Descripción |
|---------|-------------|
| **1** | Configuración de librerías |
| **2** | Carga de datos y exploración inicial |
| **3** | EDA con visualizaciones geográficas |
| **4** | Transformación de datos para MongoDB |
| **5** | Conexión y carga de datos a MongoDB |
| **6** | Configuración del clúster Docker |
| **7** | Verificación del Replica Set |
| **8** | Pruebas de replicación (escritura → lectura secundarios) |
| **9** | 15 consultas CRUD y agregaciones |

## 🔍 Consultas CRUD Implementadas

### Lecturas (1–4)
- Ventas por cliente en últimos 3 meses
- Total gastado agrupado por producto
- Productos con stock disminuido >15%
- Lectura desde nodo secundario (`readPreference: secondary`)

### Actualizaciones (5–7)
- Actualización de precio por rango de fecha
- Actualización condicional de cliente
- Ajuste de precio basado en volumen de ventas

### Eliminaciones (8–10)
- Eliminar productos con stock en cero
- Eliminar ventas por ciudad
- Eliminar clientes bajo un valor mínimo

### Agregaciones (11–15)
- Total de ventas por cliente
- Productos más vendidos por trimestre
- Ventas por ciudad (último mes)
- Correlación precio-stock
- Top 5 productos por ingresos

## 📈 Dataset

| Dataset | Registros | Tamaño |
|---------|-----------|--------|
| **Clientes Olist** | 99,441 | 9 MB |
| **Ventas (simuladas)** | 10,000+ | 1.1 MB |
| **Productos** | 100+ | 1.5 KB |

**Fuente:** [Olist Brazilian E-Commerce (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## 🛠️ Tecnologías

| Tecnología | Uso |
|---|---|
| **MongoDB 7.0** | Base de datos con Replica Set |
| **Docker Compose** | Orquestación de contenedores |
| **Python** | Procesamiento de datos y consultas |
| **Pandas** | EDA y manipulación de datos |
| **Matplotlib + Seaborn** | Visualizaciones |
| **PyMongo** | Driver de MongoDB |
| **Jupyter Notebook** | Análisis interactivo |

## 📝 Licencia

Este proyecto está bajo la Licencia MIT — ver el archivo [LICENSE](LICENSE) para más detalles.
