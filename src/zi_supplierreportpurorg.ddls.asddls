@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Purchasing Data'
define view entity ZI_SupplierReportPurOrg
  as select from I_SupplierPurchasingOrg
{
      @EndUserText.label: 'Supplier'
  key Supplier,
      @EndUserText.label: 'Purchasing Organization'
      @UI.lineItem: [{ position: 10, label: 'Purchasing Organization' }]
  key PurchasingOrganization,
      @EndUserText.label: 'Purchasing Group'
      @UI.lineItem: [{ position: 20, label: 'Purchasing Group' }]
      PurchasingGroup,
      @EndUserText.label: 'Incoterms'
      @UI.lineItem: [{ position: 30, label: 'Incoterms' }]
      IncotermsClassification,
      @EndUserText.label: 'Incoterms Location'
      @UI.lineItem: [{ position: 40, label: 'Incoterms Location' }]
      IncotermsLocation1,
      @EndUserText.label: 'Payment Terms (Purchasing)'
      @UI.lineItem: [{ position: 50, label: 'Payment Terms (Purchasing)' }]
      PaymentTerms
}
