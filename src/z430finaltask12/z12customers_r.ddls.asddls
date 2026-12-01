@AbapCatalog.viewEnhancementCategory:  [#PROJECTION_LIST]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Basic CDS View für Kunden'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z12CUSTOMERS_R as select from z12customers
{
    key customerid,
    first_name,
    last_name,
    city,
    street,
    postcode
}
//  ALT<-----
