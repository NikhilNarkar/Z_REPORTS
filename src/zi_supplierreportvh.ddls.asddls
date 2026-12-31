@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZI_SupplierReportVH
  as select from I_Supplier
{
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: ['SupplierName']
  key Supplier,
      SupplierName,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      OrganizationBPName1,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      OrganizationBPName2,
      CityName
}
