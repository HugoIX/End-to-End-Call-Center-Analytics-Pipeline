CREATE PROCEDURE sp_Transform_Call_Center_Data
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        -- Insertamos en la tabla limpia leyendo desde el Staging
        INSERT INTO Fact_Call_Center_Daily (
            id_reporte, 
            llamadas_entrantes, 
            llamadas_contestadas, 
            llamadas_abandonadas,
            tasa_respuesta,
            nivel_servicio_20s,
            velocidad_respuesta_segundos,
            duracion_hablada_segundos,
            tiempo_espera_segundos
        )
        SELECT 
            id_reporte,
            CAST(llamadas_entrantes AS INT),
            CAST(llamadas_contestadas AS INT),
            CAST(llamadas_abandonadas AS INT),
            -- 1. Tu turno: Limpia la tasa_respuesta quitando el '%' y convirtiendo a DECIMAL(5,2)
            CAST(REPLACE(tasa_respuesta, '%', '') AS DECIMAL(5,2)),
            
            -- 2. Tu turno: Limpia el nivel_servicio_20s quitando el '%' y convirtiendo a DECIMAL(5,2)
            CAST(REPLACE(nivel_servicio_20s, '%', '') AS DECIMAL(5,2)),
            
            -- 3. Tu turno: Convierte velocidad_respuesta_avg a segundos enteros usando DATEDIFF
            DATEDIFF(SECOND, '00:00:00', velocidad_respuesta_avg),

            -- 4. Tu turno: Convierte duracion_hablada_avg a segundos enteros usando DATEDIFF
            DATEDIFF(SECOND, '00:00:00', duracion_hablada_avg),

            -- 5. Tu turno: Convierte tiempo_espera_avg a segundos enteros usando DATEDIFF
            DATEDIFF(SECOND, '00:00:00', tiempo_espera_avg)


        FROM STG_Call_Center_Raw;

        COMMIT TRANSACTION;
        PRINT 'ETL ejecutado con éxito. Datos transformados y cargados.';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Error en el proceso ETL. Cambios revertidos.';
    END CATCH
END;
GO