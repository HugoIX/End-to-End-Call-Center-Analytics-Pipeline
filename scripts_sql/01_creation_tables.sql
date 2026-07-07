-- Crear la tabla de Staging para los datos crudos del Call Center
CREATE TABLE STG_Call_Center_Raw (
    id_reporte INT PRIMARY KEY,                       -- Tu llave primaria y única
    llamadas_entrantes VARCHAR(10) NOT NULL,          -- Recibe el número de llamadas como texto
    llamadas_contestadas VARCHAR(10) NOT NULL,        -- Recibe las llamadas respondidas
    tasa_respuesta VARCHAR(10) NOT NULL,             -- Recibe el porcentaje (ej: '94.01%')
    llamadas_abandonadas VARCHAR(10) NOT NULL,
    velocidad_respuesta_avg VARCHAR(20) NOT NULL,
    duracion_hablada_avg VARCHAR(20) NOT NULL,
    tiempo_espera_avg VARCHAR(20) NOT NULL,
    nivel_servicio_20s VARCHAR(10) NOT NULL
);
GO

CREATE TABLE Fact_Call_Center_Daily (
    id_reporte INT PRIMARY KEY,
    llamadas_entrantes INT NOT NULL,
    llamadas_contestadas INT NOT NULL,
    llamadas_abandonadas INT NOT NULL,
    tasa_respuesta DECIMAL(5,2) NOT NULL,       -- Guardará 94.01 en vez de '94.01%'
    nivel_servicio_20s DECIMAL(5,2) NOT NULL,   -- Guardará 76.28 en vez de '76.28%'
    velocidad_respuesta_segundos INT NOT NULL,   -- Convertiremos '0:00:17' a 17 segundos puros
    duracion_hablada_segundos INT NOT NULL,      -- Convertiremos '0:02:14' a 134 segundos puros
    tiempo_espera_segundos INT NOT NULL          -- Convertiremos '0:02:45' a 165 segundos puros
);
GO