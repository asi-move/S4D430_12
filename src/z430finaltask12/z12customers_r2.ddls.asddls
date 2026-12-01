@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z12CUSTOMERS_R2 as select from z12customers
{
    key customerid as Customerid,
    first_name as FirstName,
    last_name as LastName,
    city as City,
    street as Street,
    postcode as Postcode
}
