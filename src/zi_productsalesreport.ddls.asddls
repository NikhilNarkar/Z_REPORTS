@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Sales Org Data'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
@UI.headerInfo: {
  typeName: 'Product Sales Org Data',
  typeNamePlural: 'Sales Org Data',
  title: { type: #STANDARD, value: 'ProductSalesOrg' },
  description: { type: #STANDARD, value: 'ProductDistributionChnl' }
}
define root view entity ZI_ProductSalesReport
  as select from I_ProductSalesDelivery
{
      @UI.facet: [
        { id: 'Sales', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Sales Org. / Distribution Channel', targetQualifier: 'Sales', position: 10 }
      ]
      @UI.hidden: true
  key Product,
      @UI: { lineItem: [{ position: 10 }], fieldGroup: [{ qualifier: 'Sales', position: 20 }] }
  key ProductSalesOrg,
      @UI: { lineItem: [{ position: 20 }], fieldGroup: [{ qualifier: 'Sales', position: 30 }] }
  key ProductDistributionChnl,
      @UI: { lineItem: [{ position: 30 }], fieldGroup: [{ qualifier: 'Sales', position: 40 }] }
      AccountDetnProductGroup,
      @UI: { lineItem: [{ position: 40 }], fieldGroup: [{ qualifier: 'Sales', position: 50 }] }
      ItemCategoryGroup,
      @UI: { lineItem: [{ position: 50 }], fieldGroup: [{ qualifier: 'Sales', position: 60 }] }
      FirstSalesSpecProductGroup
}
