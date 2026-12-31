@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier Report - First Company Code'
define view entity ZI_SupplierReportCompanyKey
  as select from ZI_SupplierReportCompany
{
  key Supplier,
      min( CompanyCode ) as CompanyCode,
      count( * )         as NumberOfCompanyCodes
}
group by Supplier
