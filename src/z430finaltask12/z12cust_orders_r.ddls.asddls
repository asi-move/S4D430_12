@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View für Bestellungen'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z12CUST_ORDERS_R 
 with parameters
    p_customerid : z12_customid
   as select from z12cust_orders
 association [1..1] to Z12CUSTOMERS_R as _Customer
    on $projection.customerid = _Customer.customerid
{
    key orderid,
    customerid,
    @Semantics.amount.currencyCode: 'currency'
    amount,
    currency,
    _Customer
}
where customerid    =$parameters.p_customerid
