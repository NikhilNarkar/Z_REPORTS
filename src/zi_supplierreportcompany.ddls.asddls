@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Company Code Data'
define view entity ZI_SupplierReportCompany
  as select from I_SupplierCompany
{
      @EndUserText.label: 'Supplier'
  key Supplier,
      @EndUserText.label: 'Company Code'
      @UI.lineItem: [{ position: 10, label: 'Company Code' }]
  key CompanyCode,
      @EndUserText.label: 'Reconciliation Account'
      @UI.lineItem: [{ position: 20, label: 'Reconciliation Account' }]
      ReconciliationAccount,
      @EndUserText.label: 'Payment Terms (FI)'
      @UI.lineItem: [{ position: 30, label: 'Payment Terms (FI)' }]
      PaymentTerms
}
