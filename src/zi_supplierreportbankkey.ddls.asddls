@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier Report - First Bank'
define view entity ZI_SupplierReportBankKey
  as select from ZI_SupplierReportBank
{
  key Supplier,
      min( BankIdentification ) as BankIdentification,
      count( * )                as NumberOfBanks
}
group by Supplier
