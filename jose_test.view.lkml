
view: jose_test {
  derived_table: {
    sql: {% raw %} SELECT * FROM demo_db.Countries {% endraw %} ;;
  }

  measure: count {
    type: count
    drill_fields: [detail*]
  }

  dimension: country {
    type: string
    sql: ${TABLE}.country ;;
  }

  dimension: state {
    type: string
    sql: ${TABLE}.state ;;
  }

  dimension: binary_value {
    type: string
    sql: ${TABLE}.binary_value ;;
  }

  set: detail {
    fields: [
        country,
	state,
	binary_value
    ]
  }
}
