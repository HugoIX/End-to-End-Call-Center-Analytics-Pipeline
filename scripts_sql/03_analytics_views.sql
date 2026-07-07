CREATE VIEW vw_Resumen_Critico_CallCenter AS
SELECT 
    id_reporte,
    llamadas_entrantes,
    nivel_servicio_20s,
    
    -- Columna condicional calculada para alertas operativas
    CASE 
        WHEN nivel_servicio_20s < 80.00 THEN 'ALERTA: Bajo Nivel de Servicio'
        ELSE 'Operación Estable'
    END AS estatus_operacion

FROM Fact_Call_Center_Daily;
GO