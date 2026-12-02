@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lagerbelegung'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z_R_ZEXAM12_ACMAT_AGG 
            as select from zexam12_acmat
{
//    key matid as Matid,
    key factory_warehouse as FactoryWarehouse,
    @Semantics.quantity.unitOfMeasure: 'UnitMeas'
    sum(quant_warehouse) as TotalQuanW,
    
    unit_meas as UnitMeas
}
    group by 
            factory_warehouse,
            unit_meas
