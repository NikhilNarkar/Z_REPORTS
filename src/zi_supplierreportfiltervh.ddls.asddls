@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Filter Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
define view entity ZI_SupplierReportFilterVH
  as select from I_Supplier

  association [0..1] to I_CountryText              as _CountryText
    on  $projection.Country   = _CountryText.Country
    and _CountryText.Language = $session.system_language

  association [0..1] to I_RegionText               as _RegionText
    on  $projection.Country   = _RegionText.Country
    and $projection.Region    = _RegionText.Region
    and _RegionText.Language  = $session.system_language

  association [0..1] to I_SupplierAccountGroupText as _AccountGroupText
    on  $projection.SupplierAccountGroup = _AccountGroupText.SupplierAccountGroup
    and _AccountGroupText.Language       = $session.system_language
{
  key Supplier,
      @ObjectModel.text.element: ['AccountGroupName']
      SupplierAccountGroup,
      _AccountGroupText.AccountGroupName as AccountGroupName,
      CityName,
      @ObjectModel.text.element: ['RegionName']
      Region,
      _RegionText.RegionName             as RegionName,
      @ObjectModel.text.element: ['CountryName']
      Country,
      _CountryText.CountryName           as CountryName
}
