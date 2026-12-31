@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer Report - Company Code Data'
define view entity ZI_CustomerReportCompany
  as select from I_CustomerCompany
{
      @EndUserText.label: 'Customer'
  key Customer,
      @EndUserText.label: 'Company Code'
      @UI.lineItem: [{ position: 10, label: 'Company Code' }]
  key CompanyCode,
      @EndUserText.label: 'Reconciliation Account'
      @UI.lineItem: [{ position: 20, label: 'Reconciliation Account' }]
      ReconciliationAccount,
      @EndUserText.label: 'Payment Terms'
      @UI.lineItem: [{ position: 30, label: 'Payment Terms' }]
      PaymentTerms
}
