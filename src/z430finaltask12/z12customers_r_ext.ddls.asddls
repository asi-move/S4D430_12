@AbapCatalog.sqlViewAppendName: 'Z12CUST_R_EXTV'
@EndUserText.label: 'Erweiterung der Kunden CDS View'
extend view Z12CUSTOMERS_R with Z12CUSTOMERS_R_EXT
{
  z12customers.zzemail,
  z12customers.zzphone
}
