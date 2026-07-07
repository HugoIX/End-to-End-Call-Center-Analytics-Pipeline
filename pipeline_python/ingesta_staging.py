import os
import pandas as pd
from sqlalchemy import create_engine
from dotenv import load_dotenv

def ejecutar_ingesta():

    load_dotenv()

    # Encontrar la ruta del CSV de forma dinámica (Ruta relativa)
    ruta_actual = os.path.dirname(os.path.abspath(__file__))
    ruta_csv = os.path.join(ruta_actual, '..', 'data', 'Call Center Data.csv')

    print(f"Leyendo el archivo original en: {ruta_csv}")
    df = pd.read_csv(ruta_csv)

    # Limpieza rápida de nombres de columnas en Python para asegurar compatibilidad
    df.columns = [
        'id_reporte', 'llamadas_entrantes', 'llamadas_contestadas', 'tasa_respuesta', 
        'llamadas_abandonadas', 'velocidad_respuesta_avg', 'duracion_hablada_avg', 
        'tiempo_espera_avg', 'nivel_servicio_20s'
    ]

    cadena_conexion = os.getenv('DB_CONNECTION_STRING')
    if not cadena_conexion:
        raise ValueError("No se encontró la cadena de conexión en DB_CONNECTION_STRING")

    engine = create_engine(cadena_conexion)

    print("Inyectando datos crudos en STG_Call_Center_Raw...")
    df.to_sql('STG_Call_Center_Raw', con=engine, if_exists='append', index=False)
    print("Ingesta inicial completada con exito")

if __name__ == "__main__":
    ejecutar_ingesta()