@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Bank Details'
define view entity ZI_SupplierReportBank
  as select from I_BusinessPartnerSupplier as BP
    inner join I_BusinessPartnerBank as Bank
      on Bank.BusinessPartner = BP.BusinessPartner
{
      @EndUserText.label: 'Supplier'
  key BP.Supplier as Supplier,
      @EndUserText.label: 'Bank ID'
      @UI.lineItem: [{ position: 10, label: 'Bank ID' }]
  key Bank.BankIdentification as BankIdentification,
      @EndUserText.label: 'Bank Country'
      @UI.lineItem: [{ position: 20, label: 'Bank Country' }]
      Bank.BankCountryKey as BankCountryKey,
      @EndUserText.label: 'Bank Name'
      @UI.lineItem: [{ position: 30, label: 'Bank Name' }]
      Bank.BankName as BankName,
      @EndUserText.label: 'Bank Key / IFSC'
      @UI.lineItem: [{ position: 40, label: 'Bank Key / IFSC' }]
      Bank.BankNumber as BankNumber,
      @EndUserText.label: 'Bank Account Number'
      @UI.lineItem: [{ position: 50, label: 'Bank Account Number' }]
      Bank.BankAccount as BankAccount,
      @EndUserText.label: 'Account Holder'
      @UI.lineItem: [{ position: 60, label: 'Account Holder' }]
      Bank.BankAccountHolderName as BankAccountHolderName,
      @EndUserText.label: 'Control Key'
      @UI.lineItem: [{ position: 70, label: 'Control Key' }]
      Bank.BankControlKey as BankControlKey,
      @EndUserText.label: 'Reference Details'
      @UI.lineItem: [{ position: 80, label: 'Reference Details' }]
      Bank.BankAccountReferenceText as BankAccountReferenceText
}
where BP.Supplier <> ''
