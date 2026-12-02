CLASS zcl12_fill_zexam DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl12_fill_zexam IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA lt_acmat TYPE TABLE of zexam12_acmat.
    lt_acmat = VALUE #(
            ( matid     =   'MAT001' factory_warehouse  =   '1010' quant_warehouse = 100 unit_meas = 'M3' )
            ( matid     =   'M00002' factory_warehouse  =   '1010' quant_warehouse = 200 unit_meas = 'M3' )
            ( matid     =   'M00003' factory_warehouse  =   '1020' quant_warehouse = 300 unit_meas = 'M3' )
            ( matid     =   'M00004' factory_warehouse  =   '1010' quant_warehouse = 400 unit_meas = 'M3' )
            ( matid     =   'M00005' factory_warehouse  =   '1030' quant_warehouse = 500 unit_meas = 'M3' )
            ( matid     =   'M00006' factory_warehouse  =   '1030' quant_warehouse = 600 unit_meas = 'M3' )
            ( matid     =   'M00007' factory_warehouse  =   '1030' quant_warehouse = 700 unit_meas = 'M3' )
            ( matid     =   'M00008' factory_warehouse  =   '1040' quant_warehouse = 700 unit_meas = 'M3' )
            ( matid     =   'M00009' factory_warehouse  =   '1020' quant_warehouse = 700 unit_meas = 'M3' )
            ( matid     =   'M00010' factory_warehouse  =   '1040' quant_warehouse = 700 unit_meas = 'M3' )
     ).
     delete from zexam12_acmat.
     INSERT      zexam12_acmat from table @lt_acmat.
     out->write( |{ sy-dbcnt } Datensätze erfolgreich in zexam12_acmat eingefügt| ).

  ENDMETHOD.
ENDCLASS.
