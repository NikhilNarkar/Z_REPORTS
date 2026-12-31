@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Plant Data'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
@UI.headerInfo: {
  typeName: 'Product Plant Data',
  typeNamePlural: 'Plant Data',
  title: { type: #STANDARD, value: 'Plant' },
  description: { type: #STANDARD, value: 'PlantName' }
}
define root view entity ZI_ProductPlantReport
  as select from I_ProductPlantBasic as PlantBasic
 
  left outer join I_Productplantsales as PlantSales
    on  PlantSales.Product = PlantBasic.Product
    and PlantSales.Plant   = PlantBasic.Plant
 
  left outer join I_ProductPlantIntlTrd as IntlTrade
    on  IntlTrade.Product = PlantBasic.Product
    and IntlTrade.Plant   = PlantBasic.Plant
 
  left outer join I_ProductSupplyPlanning as SupplyPlanning
    on  SupplyPlanning.Product = PlantBasic.Product
    and SupplyPlanning.Plant   = PlantBasic.Plant
 
  left outer join I_Productplantqtmanagement as QtMgmt
    on  QtMgmt.Product = PlantBasic.Product
    and QtMgmt.Plant   = PlantBasic.Plant
 
  left outer join I_ProductPlantCosting as PlantCosting
    on  PlantCosting.Product = PlantBasic.Product
    and PlantCosting.Plant   = PlantBasic.Plant
 
  association [0..1] to I_Plant   as _Plant   on $projection.Plant   = _Plant.Plant
  association [0..1] to I_Product as _Product on $projection.Product = _Product.Product
{
      @UI.facet: [
        { id: 'PlantGen', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Sales General/Plant, Purchasing, Intl. Trade', targetQualifier: 'PlantGen', position: 10 },
        { id: 'MRP', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'MRP 1 - 4', targetQualifier: 'MRP', position: 20 },
        { id: 'QM', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Quality Management', targetQualifier: 'QM', position: 30 },
        { id: 'Costing', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Costing 1', targetQualifier: 'Costing', position: 40 }
      ]
      @UI.hidden: true
  key PlantBasic.Product,
      @ObjectModel.text.element: ['PlantName']
      @UI: { lineItem: [{ position: 10 }], fieldGroup: [{ qualifier: 'PlantGen', position: 10 }] }
  key PlantBasic.Plant,
      @UI.hidden: true
      _Plant.PlantName                      as PlantName,
      @UI.hidden: true
      _Product.BaseUnit                     as BaseUnit,
 
      /* ---------- Sales: General/Plant, Purchasing, Plant Data ---------- */
      @UI: { fieldGroup: [{ qualifier: 'PlantGen', position: 20 }] }
      PlantBasic.AvailabilityCheckType,
      @UI: { fieldGroup: [{ qualifier: 'PlantGen', position: 30 }] }
      PlantBasic.IsBatchManagementRequired,
      @UI: { fieldGroup: [{ qualifier: 'PlantGen', position: 40 }] }
      PlantSales.LoadingGroup,
      @UI: { lineItem: [{ position: 20 }], fieldGroup: [{ qualifier: 'PlantGen', position: 50 }] }
      PlantBasic.ProfitCenter,
      @UI: { fieldGroup: [{ qualifier: 'PlantGen', position: 60 }] }
      PlantBasic.SerialNumberProfile,
      @UI: { lineItem: [{ position: 30 }], fieldGroup: [{ qualifier: 'PlantGen', position: 70 }] }
      PlantBasic.PurchasingGroup,
      @UI: { fieldGroup: [{ qualifier: 'PlantGen', position: 80 }] }
      PlantBasic.PeriodType,
      @UI: { fieldGroup: [{ qualifier: 'PlantGen', position: 90 }] }
      PlantBasic.ProductionInvtryManagedLoc,
 
      /* ---------- International Trade ---------- */
      @UI: { lineItem: [{ position: 40 }], fieldGroup: [{ qualifier: 'PlantGen', position: 100 }] }
      IntlTrade.ConsumptionTaxCtrlCode,
 
      /* ---------- MRP 1-4 ---------- */
      @UI: { lineItem: [{ position: 50 }], fieldGroup: [{ qualifier: 'MRP', position: 10 }] }
      SupplyPlanning.MRPType,
      @UI: { lineItem: [{ position: 60 }], fieldGroup: [{ qualifier: 'MRP', position: 20 }] }
      SupplyPlanning.MRPResponsible,
      @UI: { lineItem: [{ position: 70 }], fieldGroup: [{ qualifier: 'MRP', position: 30 }] }
      SupplyPlanning.LotSizingProcedure,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 40 }] }
      SupplyPlanning.MinimumLotSizeQuantity,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 50 }] }
      SupplyPlanning.FixedLotSizeQuantity,
      @UI: { lineItem: [{ position: 80 }], fieldGroup: [{ qualifier: 'MRP', position: 60 }] }
      SupplyPlanning.ProcurementType,
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 70 }] }
      SupplyPlanning.ProcurementSubType,
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 80 }] }
      SupplyPlanning.MatlCompIsMarkedForBackflush,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      @UI: { lineItem: [{ position: 90 }], fieldGroup: [{ qualifier: 'MRP', position: 90 }] }
      SupplyPlanning.SafetyStockQuantity,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 100 }] }
      SupplyPlanning.MinimumSafetyStockQuantity,
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 110 }] }
      SupplyPlanning.PlanningStrategyGroup,
      @UI: { fieldGroup: [{ qualifier: 'MRP', position: 120 }] }
      SupplyPlanning.DependentRequirementsType,
 
      /* ---------- Quality Management ---------- */
      @UI: { fieldGroup: [{ qualifier: 'QM', position: 10 }] }
      QtMgmt.HasPostToInspectionStock,
 
      /* ---------- Costing 1 ---------- */
      @UI: { fieldGroup: [{ qualifier: 'Costing', position: 10 }] }
      PlantCosting.ProductIsCostingRelevant
}
