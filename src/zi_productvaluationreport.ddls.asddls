@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Valuation'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
@UI.headerInfo: {
  typeName: 'Product Valuation',
  typeNamePlural: 'Valuation Data',
  title: { type: #STANDARD, value: 'ValuationArea' }
}
define root view entity ZI_ProductValuationReport
  as select from I_ProductValuationBasic as ValBasic
 
  left outer join I_ProductValuationCosting as ValCosting
    on  ValCosting.Product       = ValBasic.Product
    and ValCosting.ValuationArea = ValBasic.ValuationArea
    and ValCosting.ValuationType = ValBasic.ValuationType
{
      @UI.facet: [
        { id: 'Acct', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Accounting 1', targetQualifier: 'Acct', position: 10 },
        { id: 'Cost', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Costing 1', targetQualifier: 'Cost', position: 20 }
      ]
      @UI.hidden: true
  key ValBasic.Product,
      @UI: { lineItem: [{ position: 10 }], fieldGroup: [{ qualifier: 'Acct', position: 10 }] }
  key ValBasic.ValuationArea,
      @UI: { lineItem: [{ position: 20 }], fieldGroup: [{ qualifier: 'Acct', position: 20 }] }
  key ValBasic.ValuationType,
 
      /* ---------- Accounting 1 ---------- */
      @UI: { lineItem: [{ position: 30 }], fieldGroup: [{ qualifier: 'Acct', position: 30 }] }
      ValBasic.ValuationClass,
      @UI: { lineItem: [{ position: 40 }], fieldGroup: [{ qualifier: 'Acct', position: 40 }] }
      ValBasic.ValuationCategory,
      @UI: { lineItem: [{ position: 50 }], fieldGroup: [{ qualifier: 'Acct', position: 50 }] }
      ValBasic.InventoryValuationProcedure,
      @UI: { fieldGroup: [{ qualifier: 'Acct', position: 60 }] }
      ValBasic.Currency,
      @Semantics.amount.currencyCode: 'Currency'
      @UI: { lineItem: [{ position: 60 }], fieldGroup: [{ qualifier: 'Acct', position: 70 }] }
      ValBasic.StandardPrice,
      @Semantics.amount.currencyCode: 'Currency'
      @UI: { lineItem: [{ position: 70 }], fieldGroup: [{ qualifier: 'Acct', position: 80 }] }
      ValBasic.MovingAveragePrice,
      @UI: { lineItem: [{ position: 80 }], fieldGroup: [{ qualifier: 'Acct', position: 90 }] }
      ValBasic.PriceUnitQty,
 
      /* ---------- Costing 1 ---------- */
      @UI: { fieldGroup: [{ qualifier: 'Cost', position: 10 }] }
      ValCosting.IsMaterialCostedWithQtyStruc,
      @UI: { fieldGroup: [{ qualifier: 'Cost', position: 20 }] }
      ValCosting.IsMaterialRelatedOrigin
}
