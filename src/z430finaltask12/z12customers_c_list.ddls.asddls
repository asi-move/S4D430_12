@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Liste der Umsätze pro Kunde'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z12CUSTOMERS_C_LIST as select from
         Z12CUSTOMERS_R2 as _Customer
          left outer join z12cust_orders as _Order
            on _Customer.Customerid = _Order.customerid
{
    key _Customer.Customerid,
    _Customer.FirstName,
    _Customer.LastName,
    _Customer.City,
    _Customer.zzemail_zag,
    _Customer.zzphone_zag,
    @Semantics.amount.currencyCode: 'currency'
      sum(_Order.amount) as total_amount,
      _Order.currency
}
group by
  _Customer.Customerid,
  _Customer.FirstName,
  _Customer.LastName,
  _Customer.City,
  _Customer.zzemail_zag,
  _Customer.zzphone_zag,
  _Order.currency
