@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Liste der Umsätze pro Kunde'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z12CUSTOMERS_C_LIST 
        as select from Z12CUSTOMERS_R
        as _Customer
  left outer join z12cust_orders as _Order
    on _Customer.customerid = _Order.customerid
{
    key _Customer.customerid,
        _Customer.first_name,
        _Customer.last_name,
        _Customer.city, 
        @Semantics.amount.currencyCode: 'currency'
        sum(_Order.amount) as total_amount,
        _Order.currency
}
    group by 
          _Customer.customerid,
          _Customer.first_name,
          _Customer.last_name,
          _Customer.city, 
          _Order.currency
