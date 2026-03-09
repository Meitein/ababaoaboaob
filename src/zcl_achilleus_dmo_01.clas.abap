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
    DATA bookings TYPE TABLE OF /dmo/C_Booking_Approver_M.

    SELECT FROM /DMO/C_Booking_Approver_M
      FIELDS *
      INTO TABLE @bookings.

    out->write( bookings ).
  ENDMETHOD.
ENDCLASS.
