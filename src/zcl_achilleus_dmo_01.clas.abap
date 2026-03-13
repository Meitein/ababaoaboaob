CLASS zcl_achilleus_dmo_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_achilleus_dmo_01 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

  DATA customers TYPE TABLE OF ZACHILLEUS_FlightKPIs.

  SELECT FROM ZACHILLEUS_FlightKPIs( p_city = 'Walldorf' )
    FIELDS *
    INTO TABLE @customers.

    out->write( customers ).

  ENDMETHOD.
ENDCLASS.
