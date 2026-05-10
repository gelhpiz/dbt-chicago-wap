# dbt_chicago_wap – Laboratorio Tests y WAP

## Requisitos
- dbt-duckdb
- Python 3.10+

## Ejecución
```bash
# Instalar dependencias
dbt deps

# Cargar datos semilla
dbt seed --target blue

# Construir modelos
dbt run --target blue

# Ejecutar tests
dbt test --target blue

# Publicar a entorno green (WAP)
dbt run-operation publish --args '{}' --target green

dbt deps
dbt seed --target blue
dbt run --target blue
dbt test --target blue
dbt run-operation publish --args '{}' --target green