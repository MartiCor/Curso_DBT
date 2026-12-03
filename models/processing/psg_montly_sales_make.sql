{{
    config(
        materialized='table',
        tags=['processing', 'sales', 'carmake']
    )
}}

SELECT
    DATE_TRUNC('MONTH', Fecha) AS Fecha,
    Vendedor,
    Marca,
    SUM(Precio_venta - Comision_ganada) AS Venta_total,
    SUM(Porcentaje_Comision) AS Total_Porcentaje_Comision
FROM {{ ref("stg_sales_data_202p") }}
GROUP BY 1, 2, 3