CLASS zcl_fill_99_testdata DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.
    METHODS get_timestamp
      RETURNING VALUE(rv_timestamp) TYPE timestampl.
ENDCLASS.

CLASS zcl_fill_99_testdata IMPLEMENTATION.

  METHOD get_timestamp.
    GET TIME STAMP FIELD rv_timestamp.
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.

    DATA lv_ts TYPE timestampl.
    lv_ts = get_timestamp( ).

    " ========================================
    " 1. Carrier
    " ========================================
    DELETE FROM z99_carrier.
    INSERT z99_carrier FROM TABLE @( VALUE #(
      ( carrier_id = 'LH' name = 'Lufthansa'         currency_code = 'EUR'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'AA' name = 'American Airlines'  currency_code = 'USD'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'SQ' name = 'Singapore Airlines' currency_code = 'SGD'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'BA' name = 'British Airways'    currency_code = 'GBP'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'EK' name = 'Emirates'           currency_code = 'AED'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
    ) ).
    out->write( 'Carrier eingefügt.' ).

    " ========================================
    " 2. Connections
    " ========================================
    DELETE FROM z99_connections.
    INSERT z99_connections FROM TABLE @( VALUE #(
      ( carrier_id = 'LH' connection_id = '0400'
        airport_from_id = 'FRA' airport_to_id = 'JFK'
        city_from = 'Frankfurt' city_to = 'New York'
        country_from = 'DE' country_to = 'US'
        departure_time = '101000' arrival_time = '141500'
        flight_duration = 510 distance = 6198 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'LH' connection_id = '0401'
        airport_from_id = 'FRA' airport_to_id = 'SIN'
        city_from = 'Frankfurt' city_to = 'Singapore'
        country_from = 'DE' country_to = 'SG'
        departure_time = '221500' arrival_time = '163000'
        flight_duration = 720 distance = 10300 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'AA' connection_id = '0017'
        airport_from_id = 'JFK' airport_to_id = 'SFO'
        city_from = 'New York' city_to = 'San Francisco'
        country_from = 'US' country_to = 'US'
        departure_time = '080000' arrival_time = '113000'
        flight_duration = 330 distance = 4139 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'AA' connection_id = '0064'
        airport_from_id = 'SFO' airport_to_id = 'JFK'
        city_from = 'San Francisco' city_to = 'New York'
        country_from = 'US' country_to = 'US'
        departure_time = '130000' arrival_time = '212000'
        flight_duration = 320 distance = 4139 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'SQ' connection_id = '0002'
        airport_from_id = 'SIN' airport_to_id = 'SYD'
        city_from = 'Singapore' city_to = 'Sydney'
        country_from = 'SG' country_to = 'AU'
        departure_time = '090000' arrival_time = '193000'
        flight_duration = 480 distance = 6288 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'BA' connection_id = '0100'
        airport_from_id = 'LHR' airport_to_id = 'JFK'
        city_from = 'London' city_to = 'New York'
        country_from = 'GB' country_to = 'US'
        departure_time = '110000' arrival_time = '140000'
        flight_duration = 480 distance = 5570 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'EK' connection_id = '0201'
        airport_from_id = 'DXB' airport_to_id = 'FRA'
        city_from = 'Dubai' city_to = 'Frankfurt'
        country_from = 'AE' country_to = 'DE'
        departure_time = '020000' arrival_time = '063000'
        flight_duration = 390 distance = 4832 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
      ( carrier_id = 'EK' connection_id = '0202'
        airport_from_id = 'DXB' airport_to_id = 'SIN'
        city_from = 'Dubai' city_to = 'Singapore'
        country_from = 'AE' country_to = 'SG'
        departure_time = '093000' arrival_time = '213000'
        flight_duration = 420 distance = 5848 distance_unit = 'KM'
        created_by = sy-uname created_at = lv_ts
        last_changed_by = sy-uname last_changed_at = lv_ts
        local_last_changed_at = lv_ts )
    ) ).
    out->write( 'Connections eingefügt.' ).

    out->write( '=============================' ).
    out->write( 'Stammdaten erfolgreich eingefügt!' ).

  ENDMETHOD.
ENDCLASS.
