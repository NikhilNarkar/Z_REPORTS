@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier Report - First WHT Type'
define view entity ZI_SupplierReportWhTaxKey
  as select from ZI_SupplierReportWhTax
{
  key Supplier,
  key CompanyCode,
      min( WithholdingTaxType ) as WithholdingTaxType,
      count( * )                as NumberOfWhTaxTypes
}
where WithholdingTaxCode <> ''
group by Supplier, CompanyCode
