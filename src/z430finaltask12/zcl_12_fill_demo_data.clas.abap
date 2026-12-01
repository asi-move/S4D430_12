CLASS zcl_12_fill_demo_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_12_fill_demo_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DELETE FROM z12customers.
    DELETE FROM z12cust_orders.

    " 1. Kundenadressen
    DATA lt_customers TYPE TABLE OF z12customers.
    lt_customers = VALUE #(
      ( client = sy-mandt customerid = '0000000001' first_name = 'Anna Alessa'  last_name = 'Buzel'    city = 'Berlin'    street = 'Hauptstr. 1'    postcode = '10115' zzemail_zag = 'anna.schmidt@example.com'
        zzphone_zag = '+49 30 123456' )
      ( client = sy-mandt customerid = '0000000002' first_name = 'Max'   last_name = 'Mustermann' city = 'München'   street = 'Marienplatz 5'  postcode = '80331' zzemail_zag = 'mmna.mm@example.com'
        zzphone_zag = '+49 30 198765' )
      ( client = sy-mandt customerid = '0000000003' first_name = 'Laura' last_name = 'Weber'      city = 'Hamburg'   street = 'Hafenstraße 12' postcode = '20359' zzemail_zag = 'ant.stt@example.com'
        zzphone_zag = '+49 30 543210' )
    ).
    INSERT z12customers FROM TABLE @lt_customers.

    " 2. Bestellungen
    DATA lt_orders TYPE TABLE OF z12cust_orders.
    lt_orders = VALUE #(
      ( client = sy-mandt orderid = '1000000001' customerid = '0000000001' amount = '150.00'  currency = 'EUR' )
      ( client = sy-mandt orderid = '1000000002' customerid = '0000000001' amount = '89.50'   currency = 'EUR' )
      ( client = sy-mandt orderid = '1000000003' customerid = '0000000002' amount = '1200.00' currency = 'EUR' )
      ( client = sy-mandt orderid = '1000000004' customerid = '0000000003' amount = '45.00'   currency = 'EUR' )
      ( client = sy-mandt orderid = '1000000005' customerid = '0000000003' amount = '310.20'  currency = 'EUR' )
    ).
    INSERT z12cust_orders FROM TABLE @lt_orders.

    " ausgabe
    out->write( |Erfolgreich eingefügt: { lines( lt_customers ) } Kunden und { lines( lt_orders ) } Bestellungen.| ).
  ENDMETHOD.

ENDCLASS.
