@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Report - First Company Code'
define view entity ZI_CustomerReportCompanyKey
  as select from ZI_CustomerReportCompany
{
  key Customer,
      min( CompanyCode ) as CompanyCode,
      count( * )         as NumberOfCompanyCodes
}
group by Customer
