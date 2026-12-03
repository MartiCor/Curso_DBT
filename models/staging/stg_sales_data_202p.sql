SELECT 
    TRY_CAST("DATE" AS DATE) AS Fecha,
    SALESPERSON AS Vendedor,
    CUSTOMERNAME AS Comprador,
    CARMAKE AS Marca,
    CARMODEL AS Modelo,
    TRY_CAST(CARYEAR AS NUMBER) AS Anio_coche,
    SALEPRICE AS Precio_Venta,
    COMMISSIONRATE AS Porcentaje_Comision,
    COMMISSIONEARNED AS Comision_ganada
FROM {{ source("raw_bi_car", "CAR_SALES") }}
WHERE TRY_CAST("DATE" AS DATE) > '2020-01-01'