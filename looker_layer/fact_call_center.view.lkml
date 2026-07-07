view: fact_call_center_daily {
  sql_table_name: dbo.Fact_Call_Center_Daily ;;

  # ---- DIMENSIONES (Campos base ordenados por tipo) ----
  dimension: id_reporte {
    type: number
    primary_key: yes
    sql: ${TABLE}.id_reporte ;;
  }

  dimension: llamadas_entrantes {
    type: number
    sql: ${TABLE}.llamadas_entrantes ;;
  }

  dimension: nivel_servicio_20s {
    type: number
    value_format_name: decimal_2
    sql: ${TABLE}.nivel_servicio_20s ;;
  }

  # ---- MEDIDAS AVANZADAS ----

  # Total de llamadas recibidas en el histórico.
  measure: total_incoming_calls {
    type: sum
    sql: ${llamadas_entrantes} ;;
  }

  # Promedio real del nivel de servicio operativo.
  measure: promedio_nivel_servicio {
    type: average
    value_format_name: decimal_2
    sql: ${nivel_servicio_20s} ;;
  }

  # ---- Métrica compuesta avanzada: Volumen total de llamadas perdidas (Abandonadas) 
  measure: total_abandoned_calls {
    type: sum
    sql: ${TABLE}.llamadas_abandonadas ;;
  }
}