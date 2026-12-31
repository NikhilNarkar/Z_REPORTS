@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Product Units of Measure'
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
@UI.headerInfo: {
  typeName:       'Unit of Measure',
  typeNamePlural: 'Units of Measure',
  title:          { type: #STANDARD, value: 'AlternativeUnit' }
}
define root view entity ZI_ProductUoMReport
  as select from I_ProductUnitsOfMeasure
{
      @UI: { lineItem: [{ position: 10 }], identification: [{ position: 10 }] }
  key Product,
      @UI: { lineItem: [{ position: 20 }], identification: [{ position: 20 }] }
  key AlternativeUnit,
      @UI: { lineItem: [{ position: 30 }], identification: [{ position: 30 }] }
      QuantityNumerator,
      @UI: { lineItem: [{ position: 40 }], identification: [{ position: 40 }] }
      QuantityDenominator,
      @UI: { lineItem: [{ position: 50 }], identification: [{ position: 50 }] }
      BaseUnit,
      @UI: { lineItem: [{ position: 60 }], identification: [{ position: 60 }] }
      UnitOfMeasureCategory,
      @UI: { lineItem: [{ position: 70 }], identification: [{ position: 70 }] }
      GrossWeight,
      @UI.identification: [{ position: 80 }]
      WeightUnit,
      @UI: { lineItem: [{ position: 90 }], identification: [{ position: 90 }] }
      MaterialVolume,
      @UI.identification: [{ position: 100 }]
      VolumeUnit,
      @UI: { lineItem: [{ position: 110 }], identification: [{ position: 110 }] }
      UnitSpecificProductLength,
      @UI: { lineItem: [{ position: 120 }], identification: [{ position: 120 }] }
      UnitSpecificProductWidth,
      @UI: { lineItem: [{ position: 130 }], identification: [{ position: 130 }] }
      UnitSpecificProductHeight,
      @UI.identification: [{ position: 140 }]
      ProductMeasurementUnit,
      @UI: { lineItem: [{ position: 150 }], identification: [{ position: 150 }] }
      GlobalTradeItemNumber,
      @UI.identification: [{ position: 160 }]
      GlobalTradeItemNumberCategory,
      @UI.identification: [{ position: 170 }]
      ProductGTINVariant,
      @UI.identification: [{ position: 180 }]
      LowerLevelPackagingUnit,
      @UI.identification: [{ position: 190 }]
      RemainingVolumeAfterNesting,
      @UI.identification: [{ position: 200 }]
      MaximumStackingFactor,
      @UI.identification: [{ position: 210 }]
      CapacityUsage
}
