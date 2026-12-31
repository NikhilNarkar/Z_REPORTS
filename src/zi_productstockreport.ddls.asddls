@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Total Stock'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #XL, dataClass: #TRANSACTIONAL }
@UI.headerInfo: {
  typeName: 'Product Total Stock',
  typeNamePlural: 'Total Stock',
  title: { type: #STANDARD, value: 'Plant' }
}
define root view entity ZI_ProductStockReport
  as select from I_MaterialStock_2
{
      @UI.facet: [
        { id: 'Stock', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Total Stock', targetQualifier: 'Stock', position: 10 }
      ]
      @UI.hidden: true
  key Material  as Product,
      @UI: { lineItem: [{ position: 10 }], fieldGroup: [{ qualifier: 'Stock', position: 10 }] }
  key Plant,
      @UI.hidden: true
      MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      @UI: { lineItem: [{ position: 20 }], fieldGroup: [{ qualifier: 'Stock', position: 20 }] }
      sum( MatlWrhsStkQtyInMatlBaseUnit ) as TotalStockQuantity
}
group by
  Material,
  Plant,
  MaterialBaseUnit
