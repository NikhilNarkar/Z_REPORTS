@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Sales Tax'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
@UI.headerInfo: {
  typeName: 'Product Sales Tax',
  typeNamePlural: 'Sales Tax Data',
  title: { type: #STANDARD, value: 'Country' },
  description: { type: #STANDARD, value: 'CountryName' }
}
define root view entity ZI_ProductTaxReport
  as select from I_ProductSalesTax
 
  association [0..1] to I_CountryText as _CountryText
    on  $projection.Country   = _CountryText.Country
    and _CountryText.Language = $session.system_language
{
      @UI.facet: [
        { id: 'Tax', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Tax Classification', targetQualifier: 'Tax', position: 10 }
      ]
      @UI.hidden: true
  key Product,
      @ObjectModel.text.element: ['CountryName']
      @UI: { lineItem: [{ position: 10 }], fieldGroup: [{ qualifier: 'Tax', position: 20 }] }
  key Country,
      @UI: { lineItem: [{ position: 20 }], fieldGroup: [{ qualifier: 'Tax', position: 30 }] }
  key TaxCategory,
      @UI: { lineItem: [{ position: 30 }], fieldGroup: [{ qualifier: 'Tax', position: 40 }] }
      TaxClassification,
      @UI.hidden: true
      _CountryText.CountryName as CountryName
}
