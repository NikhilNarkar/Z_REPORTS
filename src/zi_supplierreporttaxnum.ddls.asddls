@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Tax Numbers'
define view entity ZI_SupplierReportTaxNum
  as select from I_BusinessPartnerSupplier as BP
    inner join I_Businesspartnertaxnumber as TaxNum
      on TaxNum.BusinessPartner = BP.BusinessPartner
{
      @EndUserText.label: 'Supplier'
  key BP.Supplier as Supplier,
      @EndUserText.label: 'Tax Category'
      @UI.lineItem: [{ position: 10, label: 'Tax Category' }]
  key TaxNum.BPTaxType as BPTaxType,
      @EndUserText.label: 'Tax Number'
      @UI.lineItem: [{ position: 20, label: 'Tax Number' }]
      TaxNum.BPTaxNumber as BPTaxNumber,
      @EndUserText.label: 'Tax Number (Long)'
      @UI.lineItem: [{ position: 30, label: 'Tax Number (Long)' }]
      TaxNum.BPTaxLongNumber as BPTaxLongNumber
}
where BP.Supplier <> ''
