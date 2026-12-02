@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Materialbestand view'
//@Metadata.ignorePropagatedAnnotations: true
define root view entity z_r_zexam12_acmat 
         as select from zexam12_acmat
{
    key matid as Matid,
    factory_warehouse as FactoryWarehouse,
    @Semantics.quantity.unitOfMeasure: 'UnitMeas'
    quant_warehouse as QuantWarehouse,
    unit_meas as UnitMeas
//    _association_name // Make association public
}
