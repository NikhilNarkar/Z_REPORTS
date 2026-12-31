@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZI_CustomerReportVH
  as select from I_Customer
{
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: ['CustomerName']
  key Customer,
      CustomerName,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      OrganizationBPName1,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      OrganizationBPName2,
      CityName
}
