@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Report - Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
define view entity ZI_ProductReportVH
  as select from I_Product
 
  association [0..1] to I_ProductGroupText_2 as _ProductGroupText
    on  $projection.ProductGroup   = _ProductGroupText.ProductGroup
    and _ProductGroupText.Language = $session.system_language
{
  key Product,
      ProductType,
      @ObjectModel.text.element: ['ProductGroupName']
      ProductGroup,
      _ProductGroupText.ProductGroupName as ProductGroupName,
      BaseUnit,
      Division,
      CrossPlantStatus,
      CreatedByUser
}
