CLASS zcl_achilleus_abap_cds_06 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_achilleus_abap_cds_06 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA lv_city TYPE /dmo/city VALUE 'Berlin'.

    SELECT CustomerID,
           CustomerName,
           TotalRevenue
      FROM zachilleus_flightkpis( p_city = @lv_city )
      ORDER BY TotalRevenue DESCENDING
      INTO TABLE @DATA(lt_customers).

    " Output header
    out->write( |{ 'CUSTOMERID' WIDTH = 11 }{ 'CUSTOMERNAME' WIDTH = 20 }{ 'TOTALREVENUE' }| ).

    " Output data
    LOOP AT lt_customers INTO DATA(ls_customer).
      out->write(
          |{ ls_customer-CustomerID WIDTH = 11 }{ ls_customer-CustomerName WIDTH = 20 }{ ls_customer-TotalRevenue DECIMALS = 0 }| ).
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
