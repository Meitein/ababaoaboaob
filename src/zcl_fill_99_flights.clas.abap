CLASS zcl_fill_99_flights DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.
    METHODS get_uuid
      RETURNING VALUE(rv_uuid) TYPE sysuuid_c32.
    METHODS get_timestamp
      RETURNING VALUE(rv_timestamp) TYPE timestampl.
ENDCLASS.

CLASS zcl_fill_99_flights IMPLEMENTATION.

  METHOD get_uuid.
    TRY.
        rv_uuid = cl_system_uuid=>create_uuid_c32_static( ).
      CATCH cx_uuid_error.
    ENDTRY.
  ENDMETHOD.

  METHOD get_timestamp.
    GET TIME STAMP FIELD rv_timestamp.
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.

    DELETE FROM z99_flights.

    DATA lt_flights TYPE TABLE OF z99_flights.
    DATA lv_ts TYPE timestampl.
    lv_ts = get_timestamp( ).

    " --- Lufthansa FRA -> JFK ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'LH' connection_id = '0400' flight_date = '20250401'
      price = '850.00' currency_code = 'EUR' plane_type_id = 'A380'
      seats_max = 385 seats_occupied = 320
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'LH' connection_id = '0400' flight_date = '20250515'
      price = '920.00' currency_code = 'EUR' plane_type_id = 'A380'
      seats_max = 385 seats_occupied = 190
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'LH' connection_id = '0400' flight_date = '20250701'
      price = '1100.00' currency_code = 'EUR' plane_type_id = 'A380'
      seats_max = 385 seats_occupied = 380
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- Lufthansa FRA -> Singapore ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'LH' connection_id = '0401' flight_date = '20250410'
      price = '1200.00' currency_code = 'EUR' plane_type_id = '747'
      seats_max = 350 seats_occupied = 210
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'LH' connection_id = '0401' flight_date = '20251001'
      price = '999.00' currency_code = 'EUR' plane_type_id = '747'
      seats_max = 350 seats_occupied = 0
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- American Airlines JFK -> SFO ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'AA' connection_id = '0017' flight_date = '20250605'
      price = '550.00' currency_code = 'USD' plane_type_id = '767'
      seats_max = 280 seats_occupied = 140
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'AA' connection_id = '0017' flight_date = '20250820'
      price = '600.00' currency_code = 'USD' plane_type_id = '767'
      seats_max = 280 seats_occupied = 275
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- American Airlines SFO -> JFK ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'AA' connection_id = '0064' flight_date = '20250425'
      price = '580.00' currency_code = 'USD' plane_type_id = '767'
      seats_max = 280 seats_occupied = 50
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- Singapore Airlines SIN -> SYD ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'SQ' connection_id = '0002' flight_date = '20250501'
      price = '950.00' currency_code = 'SGD' plane_type_id = 'A350'
      seats_max = 300 seats_occupied = 299
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'SQ' connection_id = '0002' flight_date = '20250815'
      price = '880.00' currency_code = 'SGD' plane_type_id = 'A350'
      seats_max = 300 seats_occupied = 100
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- British Airways LHR -> JFK ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'BA' connection_id = '0100' flight_date = '20250412'
      price = '750.00' currency_code = 'GBP' plane_type_id = '777'
      seats_max = 320 seats_occupied = 310
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'BA' connection_id = '0100' flight_date = '20250620'
      price = '680.00' currency_code = 'GBP' plane_type_id = '777'
      seats_max = 320 seats_occupied = 160
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- Emirates DXB -> FRA ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'EK' connection_id = '0201' flight_date = '20250530'
      price = '700.00' currency_code = 'AED' plane_type_id = 'A380'
      seats_max = 500 seats_occupied = 490
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    " --- Emirates DXB -> SIN ---
    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'EK' connection_id = '0202' flight_date = '20250505'
      price = '820.00' currency_code = 'AED' plane_type_id = '777'
      seats_max = 350 seats_occupied = 175
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    APPEND VALUE #( flight_id = get_uuid( )
      carrier_id = 'EK' connection_id = '0202' flight_date = '20250901'
      price = '790.00' currency_code = 'AED' plane_type_id = '777'
      seats_max = 350 seats_occupied = 30
      created_by = sy-uname created_at = lv_ts
      last_changed_by = sy-uname last_changed_at = lv_ts
      local_last_changed_at = lv_ts ) TO lt_flights.

    INSERT z99_flights FROM TABLE @lt_flights.
    out->write( |Flights eingefügt: { lines( lt_flights ) } Einträge| ).

    out->write( '=============================' ).
    out->write( 'Flight-Testdaten erfolgreich eingefügt!' ).

  ENDMETHOD.
ENDCLASS.
