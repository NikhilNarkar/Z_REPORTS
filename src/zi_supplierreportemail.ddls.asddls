@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier Report - Default Email'
define view entity ZI_SupplierReportEmail
  as select from I_AddressEmailAddress_2
{
  key AddressID,
      max( EmailAddress ) as EmailAddress
}
where AddressPersonID              = ''
  and EmailAddressIsCurrentDefault = 'X'
group by AddressID
