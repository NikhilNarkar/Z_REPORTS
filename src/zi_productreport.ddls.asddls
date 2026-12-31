@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Product Master Report'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #XL, dataClass: #MASTER }
@Search.searchable: true
@ObjectModel.semanticKey: ['Product']
@UI.headerInfo: {
  typeName:       'Product',
  typeNamePlural: 'Products',
  title:          { type: #STANDARD, value: 'Product' },
  description:    { type: #STANDARD, value: 'ProductDescription' }
}
define root view entity ZI_ProductReport
  as select from I_Product
 
  association [0..1] to I_ProductDescription as _ProductDescription
    on  $projection.Product       = _ProductDescription.Product
    and _ProductDescription.Language = $session.system_language
 
  association [0..1] to I_ProductGroupText_2 as _ProductGroupText
    on  $projection.ProductGroup   = _ProductGroupText.ProductGroup
    and _ProductGroupText.Language = $session.system_language
 
  association [0..1] to I_ProductUnitsOfMeasure as _OrderUnit
    on  $projection.Product                   = _OrderUnit.Product
    and $projection.PurchaseOrderQuantityUnit = _OrderUnit.AlternativeUnit
 
  association [0..1] to I_ProductUnitsOfMeasure as _BaseUnitConv
    on  $projection.Product  = _BaseUnitConv.Product
    and $projection.BaseUnit = _BaseUnitConv.AlternativeUnit
 
  association [0..*] to ZI_ProductSalesReport      as _SalesData     on $projection.Product = _SalesData.Product
  association [0..*] to ZI_ProductTaxReport        as _TaxData       on $projection.Product = _TaxData.Product
  association [0..*] to ZI_ProductPlantReport      as _PlantData     on $projection.Product = _PlantData.Product
  association [0..*] to ZI_ProductValuationReport  as _ValuationData on $projection.Product = _ValuationData.Product
  association [0..*] to ZI_ProductStockReport      as _StockData     on $projection.Product = _StockData.Product
  association [0..*] to ZI_ProductUoMReport        as _UnitsOfMeasure on $projection.Product = _UnitsOfMeasure.Product
{
      @ObjectModel.text.element: ['ProductDescription']
      @UI.facet: [
        { id: 'BasicData', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Basic Data 1', targetQualifier: 'Basic', position: 10 },
        { id: 'SalesData', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Sales Org. Data', targetElement: '_SalesData', position: 20 },
        { id: 'TaxData', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Sales Tax Data', targetElement: '_TaxData', position: 30 },
        { id: 'PlantData', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Plant Data (Sales / Purchasing / MRP / QM / Costing)', targetElement: '_PlantData', position: 40 },
        { id: 'ValData', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Accounting & Costing (Valuation)', targetElement: '_ValuationData', position: 50 },
        { id: 'StockData', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Total Stock by Plant', targetElement: '_StockData', position: 60 },
        { id: 'UoM', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Units of Measure', targetElement: '_UnitsOfMeasure', position: 70 },
        { id: 'General', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Other General Data', targetQualifier: 'General', position: 80 },
        { id: 'Status', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Status & Validity', targetQualifier: 'Status', position: 90 },
        { id: 'Dims', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Volume, Dimensions & Contents', targetQualifier: 'Dims', position: 100 },
        { id: 'PurSales', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Purchasing & Sales (cross-plant)', targetQualifier: 'PurSales', position: 110 },
        { id: 'MfgQM', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Manufacturing & Quality', targetQualifier: 'MfgQM', position: 120 },
        { id: 'WhLog', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Warehouse & Logistics', targetQualifier: 'WhLog', position: 130 },
        { id: 'Compl', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Compliance', targetQualifier: 'Compl', position: 140 },
        { id: 'Docs', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Documents', targetQualifier: 'Docs', position: 150 },
        { id: 'Retail', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Retail / Fashion', targetQualifier: 'Retail', position: 160 },
        { id: 'Admin', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Administration', targetQualifier: 'Admin', position: 170 }
      ]
      @UI: { lineItem: [{ position: 10 }], selectionField: [{ position: 10 }], fieldGroup: [{ qualifier: 'Basic', position: 5 }] }
      @UI.textArrangement: #TEXT_SEPARATE
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_ProductStdVH', element: 'Product' } }]
  key Product,
      @UI: { lineItem: [{ position: 20 }], fieldGroup: [{ qualifier: 'Basic', position: 10 }] }
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      _ProductDescription.ProductDescription as ProductDescription,
 
      /* ---------- Basic Data 1 ---------- */
      @UI: { lineItem: [{ position: 60 }], selectionField: [{ position: 40 }], fieldGroup: [{ qualifier: 'Basic', position: 20 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_ProductReportVH', element: 'BaseUnit' }, distinctValues: true }]
      BaseUnit,
 
         // Order unit conversion; falls back to the base unit (1 : 1) if no order unit is maintained
      @EndUserText.label: 'Numerator (to Base Unit)'
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      @UI: { lineItem: [{ position: 64, label: 'Numerator (to Base Unit)' }], fieldGroup: [{ qualifier: 'Basic', position: 24 }] }
      coalesce( _OrderUnit.QuantityNumerator, _BaseUnitConv.QuantityNumerator ) as QuantityNumerator,
      @EndUserText.label: 'Denominator (to Base Unit)'
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      @UI: { lineItem: [{ position: 66, label: 'Denominator (to Base Unit)' }], fieldGroup: [{ qualifier: 'Basic', position: 26 }] }
      coalesce( _OrderUnit.QuantityDenominator, _BaseUnitConv.QuantityDenominator ) as QuantityDenominator,
      @UI: { lineItem: [{ position: 40 }], fieldGroup: [{ qualifier: 'Basic', position: 30 }] }
      @Search.defaultSearchElement: true
      ProductOldID,
      @UI: { lineItem: [{ position: 70 }], selectionField: [{ position: 50 }], fieldGroup: [{ qualifier: 'Basic', position: 40 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_ProductReportVH', element: 'Division' }, distinctValues: true }]
      Division,
      @ObjectModel.text.element: ['ProductGroupName']
      @UI: { lineItem: [{ position: 50 }], selectionField: [{ position: 30 }], fieldGroup: [{ qualifier: 'Basic', position: 50 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_ProductReportVH', element: 'ProductGroup' }, distinctValues: true }]
      ProductGroup,
      @UI.hidden: true
      _ProductGroupText.ProductGroupName as ProductGroupName,
      @UI: { fieldGroup: [{ qualifier: 'Basic', position: 60 }] }
      ExternalProductGroup,
      @UI: { fieldGroup: [{ qualifier: 'Basic', position: 70 }] }
      ItemCategoryGroup,
      @UI: { lineItem: [{ position: 100 }], fieldGroup: [{ qualifier: 'Basic', position: 80 }] }
      GrossWeight,
      @UI: { lineItem: [{ position: 110 }], fieldGroup: [{ qualifier: 'Basic', position: 90 }] }
      NetWeight,
      @UI: { fieldGroup: [{ qualifier: 'Basic', position: 100 }] }
      WeightUnit,
      @UI: { fieldGroup: [{ qualifier: 'Basic', position: 110 }] }
      TransportationGroup,
 
      /* ---------- Other General Data ---------- */
      @UI: { fieldGroup: [{ qualifier: 'General', position: 10 }] }
      ProductExternalID,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 20 }] }
      ProductOID,
      @UI: { lineItem: [{ position: 30 }], selectionField: [{ position: 20 }], fieldGroup: [{ qualifier: 'General', position: 30 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_ProductReportVH', element: 'ProductType' }, distinctValues: true }]
      ProductType,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 40 }] }
      ProductHierarchy,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 50 }] }
      ProductCategory,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 60 }] }
      IndustrySector,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 70 }] }
      AuthorizationGroup,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 80 }] }
      Brand,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 90 }] }
      SizeOrDimensionText,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 100 }] }
      IndustryStandardName,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 110 }] }
      ProductStandardID,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 120 }] }
      InternationalArticleNumberCat,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 130 }] }
      GlobalTradeItemNumberVariant,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 140 }] }
      BasicMaterial,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 150 }] }
      LaboratoryOrDesignOffice,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 160 }] }
      MaterialRevisionLevel,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 170 }] }
      ChangeNumber,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 180 }] }
      CountryOfOrigin,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 190 }] }
      CompetitorID,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 200 }] }
      ANPCode,
      @UI: { fieldGroup: [{ qualifier: 'General', position: 210 }] }
      MaintenanceStatus,
 
      /* ---------- Status & Validity ---------- */
      @UI: { lineItem: [{ position: 80 }], selectionField: [{ position: 60 }], fieldGroup: [{ qualifier: 'Status', position: 10 }] }
      IsMarkedForDeletion,
      @UI: { lineItem: [{ position: 90 }], selectionField: [{ position: 70 }], fieldGroup: [{ qualifier: 'Status', position: 20 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_ProductReportVH', element: 'CrossPlantStatus' }, distinctValues: true }]
      CrossPlantStatus,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 30 }] }
      CrossPlantStatusValidityDate,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 40 }] }
      SalesStatus,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 50 }] }
      SalesStatusValidityDate,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 60 }] }
      ProductIsLocked,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 70 }] }
      ValidityStartDate,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 80 }] }
      ProductValidStartDate,
      @UI: { fieldGroup: [{ qualifier: 'Status', position: 90 }] }
      ProductValidEndDate,
 
      /* ---------- Volume, Dimensions & Contents ---------- */
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 10 }] }
      MaterialVolume,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 20 }] }
      VolumeUnit,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 30 }] }
      BaseUnitSpecificProductLength,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 40 }] }
      BaseUnitSpecificProductWidth,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 50 }] }
      BaseUnitSpecificProductHeight,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 60 }] }
      ProductMeasurementUnit,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 70 }] }
      MaximumPackagingLength,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 80 }] }
      MaximumPackagingWidth,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 90 }] }
      MaximumPackagingHeight,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 100 }] }
      UnitForMaxPackagingDimensions,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 110 }] }
      MaximumCapacity,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 120 }] }
      OvercapacityTolerance,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 130 }] }
      HasVariableTareWeight,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 140 }] }
      ContentUnit,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 150 }] }
      NetContent,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 160 }] }
      GrossContent,
      @UI: { fieldGroup: [{ qualifier: 'Dims', position: 170 }] }
      ComparisonPriceQuantity,
 
      /* ---------- Purchasing & Sales (cross-plant) ---------- */
      @EndUserText.label: 'Order Unit'
      @UI: { lineItem: [{ position: 62, label: 'Order Unit' }], fieldGroup: [{ qualifier: 'PurSales', position: 10 }] }
      PurchaseOrderQuantityUnit,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 20 }] }
      VarblPurOrdUnitIsActive,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 30 }] }
      SourceOfSupply,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 40 }] }
      ProcurementRule,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 50 }] }
      PackagingMaterialGroup,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 60 }] }
      PackingReferenceProduct,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 70 }] }
      DiscountInKindEligibility,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 80 }] }
      SalesProduct,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 90 }] }
      ProdAllocDetnProcedure,
      @UI: { fieldGroup: [{ qualifier: 'PurSales', position: 100 }] }
      PreferredUnitOfMeasure,
 
      /* ---------- Manufacturing & Quality ---------- */
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 10 }] }
      ProductIsConfigurable,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 20 }] }
      CrossPlantConfigurableProduct,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 30 }] }
      ProductConfiguration,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 40 }] }
      ProdEffctyParamValsAreAssigned,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 50 }] }
      IsBatchManagementRequired,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 60 }] }
      IsApprovedBatchRecordReqd,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 70 }] }
      LowLevelCode,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 80 }] }
      HasEmptiesBOM,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 90 }] }
      ManufacturerNumber,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 100 }] }
      ProductManufacturerNumber,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 110 }] }
      ManufacturerPartProfile,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 120 }] }
      ManufacturerBookPartNumber,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 130 }] }
      QltyMgmtInProcmtIsActive,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 140 }] }
      QualityInspectionGroup,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 150 }] }
      QuarantinePeriod,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 160 }] }
      TimeUnitForQuarantinePeriod,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 170 }] }
      SerialNumberProfile,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 180 }] }
      SerialNoExplicitnessLevel,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 190 }] }
      SerialIdentifierAssgmtProfile,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 200 }] }
      ProductionOrInspectionMemoTxt,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 210 }] }
      ProductionMemoPageFormat,
      @UI: { fieldGroup: [{ qualifier: 'MfgQM', position: 220 }] }
      OwnInventoryManagedProduct,
 
      /* ---------- Warehouse & Logistics ---------- */
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 10 }] }
      HandlingIndicator,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 20 }] }
      WarehouseProductGroup,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 30 }] }
      WarehouseStorageCondition,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 40 }] }
      StandardHandlingUnitType,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 50 }] }
      HandlingUnitType,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 60 }] }
      AdjustmentProfile,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 70 }] }
      IsPilferable,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 80 }] }
      LogisticalProductCategory,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 90 }] }
      TransportIsInBulk,
      @UI: { fieldGroup: [{ qualifier: 'WhLog', position: 100 }] }
      ProductIsHighlyViscous,
 
      /* ---------- Compliance ---------- */
      @UI: { fieldGroup: [{ qualifier: 'Compl', position: 10 }] }
      IsRelevantForHzdsSubstances,
      @UI: { fieldGroup: [{ qualifier: 'Compl', position: 20 }] }
      DangerousGoodsIndProfile,
      @UI: { fieldGroup: [{ qualifier: 'Compl', position: 30 }] }
      ProdIsEnvironmentallyRelevant,
      @UI: { fieldGroup: [{ qualifier: 'Compl', position: 40 }] }
      IsChemicalComplianceRelevant,
      @UI: { fieldGroup: [{ qualifier: 'Compl', position: 50 }] }
      ProductCompositionIsRelevant,
 
      /* ---------- Documents ---------- */
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 10 }] }
      ProductDocumentNumber,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 20 }] }
      ProductDocumentType,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 30 }] }
      ProductDocumentVersion,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 40 }] }
      ProductDocumentPageNumber,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 50 }] }
      ProductDocumentPageCount,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 60 }] }
      ProductDocumentPageFormat,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 70 }] }
      ProductDocumentChangeNumber,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 80 }] }
      DocumentIsCreatedByCAD,
      @UI: { fieldGroup: [{ qualifier: 'Docs', position: 90 }] }
      SmartFormName,
 
      /* ---------- Retail / Fashion ---------- */
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 10 }] }
      ArticleCategory,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 20 }] }
      AssortmentListType,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 30 }] }
      HasTextilePartsWthAnimalOrigin,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 40 }] }
      ProductSeasonUsageCategory,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 50 }] }
      ProdNoInGenProdInPrepackProd,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 60 }] }
      SegmentationStructure,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 70 }] }
      SegmentationStrategy,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 80 }] }
      SegmentationIsRelevant,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 120 }] }
      ProductCharacteristic1,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 130 }] }
      ProductCharacteristic2,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 140 }] }
      ProductCharacteristic3,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 150 }] }
      FashionProdInformationField1,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 160 }] }
      FashionProdInformationField2,
      @UI: { fieldGroup: [{ qualifier: 'Retail', position: 170 }] }
      FashionProdInformationField3,
 
      /* ---------- Administration ---------- */
      @UI: { lineItem: [{ position: 120 }], selectionField: [{ position: 80 }], fieldGroup: [{ qualifier: 'Admin', position: 10 }] }
      CreationDate,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 20 }] }
      CreationTime,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 30 }] }
      CreationDateTime,
      @UI: { selectionField: [{ position: 90 }], fieldGroup: [{ qualifier: 'Admin', position: 40 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_ProductReportVH', element: 'CreatedByUser' }, distinctValues: true }]
      CreatedByUser,
      @UI: { lineItem: [{ position: 130 }], fieldGroup: [{ qualifier: 'Admin', position: 50 }] }
      LastChangeDate,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 60 }] }
      LastChangeTime,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 70 }] }
      LastChangeDateTime,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 80 }] }
      LastChangedByUser,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 90 }] }
      ProductUUID,
      @UI: { fieldGroup: [{ qualifier: 'Admin', position: 100 }] }
      ProdSupChnMgmtUUID22,
      _SalesData,
      _TaxData,
      _PlantData,
      _ValuationData,
      _StockData,
      _UnitsOfMeasure
}
