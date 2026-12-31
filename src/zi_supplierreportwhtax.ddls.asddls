@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Withholding Tax'
define view entity ZI_SupplierReportWhTax
  as select from I_SupplierWithHoldingTax
{
      @EndUserText.label: 'Supplier'
  key Supplier,
      @EndUserText.label: 'Company Code'
      @UI.lineItem: [{ position: 10, label: 'Company Code' }]
  key CompanyCode,
      @EndUserText.label: 'Withholding Tax Type'
      @UI.lineItem: [{ position: 20, label: 'Withholding Tax Type' }]
  key WithholdingTaxType,
      @EndUserText.label: 'Withholding Tax Code'
      @UI.lineItem: [{ position: 30, label: 'Withholding Tax Code' }]
      WithholdingTaxCode
}
