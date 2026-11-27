CLASS zcl_12_query_orders DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_12_query_orders IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
        DATA(lv_customer_id) = CONV z12_customid( '0000000001' ).

    SELECT FROM z12cust_orders_r( p_customerid = @lv_customer_id )
      FIELDS orderid,
             amount,
             currency,
             \_Customer-first_name AS customer_first_name,
             \_Customer-last_name  AS customer_last_name,
             \_Customer-city       AS customer_city
      INTO TABLE @DATA(lt_orders).

    out->write( |Bestellungen für Kunde { lv_customer_id }:| ).
    out->write( lt_orders ).
  ENDMETHOD.
ENDCLASS.
