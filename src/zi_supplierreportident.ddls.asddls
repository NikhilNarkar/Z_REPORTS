@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Identification Numbers'
define view entity ZI_SupplierReportIdent
  as select from I_BusinessPartnerSupplier as BP
    inner join I_BuPaIdentification as Ident
      on Ident.BusinessPartner = BP.BusinessPartner
{
      @EndUserText.label: 'Supplier'
  key BP.Supplier as Supplier,
      @EndUserText.label: 'ID Type'
      @UI.lineItem: [{ position: 10, label: 'ID Type' }]
  key Ident.BPIdentificationType as BPIdentificationType,
      @EndUserText.label: 'Identification Number'
      @UI.lineItem: [{ position: 20, label: 'Identification Number' }]
  key Ident.BPIdentificationNumber as BPIdentificationNumber,
      @EndUserText.label: 'Responsible Institution'
      @UI.lineItem: [{ position: 30, label: 'Responsible Institution' }]
      Ident.BPIdnNmbrIssuingInstitute as BPIdnNmbrIssuingInstitute,
      @EndUserText.label: 'Entry Date'
      @UI.lineItem: [{ position: 40, label: 'Entry Date' }]
      Ident.BPIdentificationEntryDate as BPIdentificationEntryDate,
      @EndUserText.label: 'Valid From'
      @UI.lineItem: [{ position: 50, label: 'Valid From' }]
      Ident.ValidityStartDate as ValidityStartDate,
      @EndUserText.label: 'Valid To'
      @UI.lineItem: [{ position: 60, label: 'Valid To' }]
      Ident.ValidityEndDate as ValidityEndDate,
      @EndUserText.label: 'Country'
      @UI.lineItem: [{ position: 70, label: 'Country' }]
      Ident.Country as Country,
      @EndUserText.label: 'Region'
      @UI.lineItem: [{ position: 80, label: 'Region' }]
      Ident.Region as Region
}
where BP.Supplier <> ''
