@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer Report'
@Search.searchable: true
@ObjectModel.semanticKey: ['Customer']
@UI.headerInfo: {
  typeName:       'Customer',
  typeNamePlural: 'Customers',
  title:          { type: #STANDARD, value: 'CustomerName' },
  description:    { type: #STANDARD, value: 'Customer' }
}
define root view entity ZC_CustomerReport
  provider contract transactional_query
  as projection on ZI_CustomerReport
{
      @UI.facet: [
        { id: 'General',  purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'General',                 targetQualifier: 'General',  position: 10  },
        { id: 'Address',  purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Address & Communication', targetQualifier: 'Address',  position: 20  },
        { id: 'CompTab',  purpose: #STANDARD, type: #LINEITEM_REFERENCE,  label: 'Company Code Data',       targetElement: '_Company',   position: 22  },
        { id: 'ShipTab',  purpose: #STANDARD, type: #LINEITEM_REFERENCE,  label: 'Consignee (Ship-to)',     targetElement: '_ShipTo',    position: 24  },
        { id: 'Tax',      purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Tax',                     targetQualifier: 'Tax',      position: 30  },
        { id: 'Status',   purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Blocks & Status',         targetQualifier: 'Status',   position: 40  },
        { id: 'Sales',    purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Sales & Payment',         targetQualifier: 'Sales',    position: 50  },
        { id: 'Regional', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Brazil / Taiwan',         targetQualifier: 'Regional', position: 60  },
        { id: 'FreeAttr', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Free Defined Attributes', targetQualifier: 'FreeAttr', position: 70  },
        { id: 'DataCtrl', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Data Controllers',        targetQualifier: 'DataCtrl', position: 80  },
        { id: 'Admin',    purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Administration',          targetQualifier: 'Admin',    position: 90  }
      ]
      @UI: { lineItem: [{ position: 10 }], selectionField: [{ position: 10 }], fieldGroup: [{ qualifier: 'General', position: 10 }] }
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportVH', element: 'Customer' } }]
  key Customer,
 
      /* ---------- General ---------- */
      // No @Search here: CustomerName is a calculated field in I_Customer and
      // would cause the same CONTAINS dump as SupplierName did.
      @UI: { lineItem: [{ position: 20 }], selectionField: [{ position: 15 }], fieldGroup: [{ qualifier: 'General', position: 20 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportVH', element: 'CustomerName' } }]
      CustomerName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 30 }]   CustomerFullName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 40 }]   BPCustomerName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 50 }]   BPCustomerFullName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 60 }]   BusinessPartnerName1,
      @UI.fieldGroup: [{ qualifier: 'General', position: 70 }]   BusinessPartnerName2,
      @UI.fieldGroup: [{ qualifier: 'General', position: 80 }]   BusinessPartnerName3,
      @UI.fieldGroup: [{ qualifier: 'General', position: 90 }]   BusinessPartnerName4,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @UI.fieldGroup: [{ qualifier: 'General', position: 100 }]
      OrganizationBPName1,
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @UI.fieldGroup: [{ qualifier: 'General', position: 110 }]
      OrganizationBPName2,
      @UI: { lineItem: [{ position: 30 }], selectionField: [{ position: 20 }], fieldGroup: [{ qualifier: 'General', position: 120 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportFilterVH', element: 'CustomerAccountGroup' }, distinctValues: true }]
      CustomerAccountGroup,
      @UI.hidden: true                                            AccountGroupName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 130 }]  AuthorizationGroup,
      @UI.fieldGroup: [{ qualifier: 'General', position: 140 }]  CustomerClassification,
      @UI.fieldGroup: [{ qualifier: 'General', position: 150 }]  CustomerCorporateGroup,
      @UI.fieldGroup: [{ qualifier: 'General', position: 160 }]  Supplier,
      @UI.fieldGroup: [{ qualifier: 'General', position: 170 }]  Language,
      @UI.fieldGroup: [{ qualifier: 'General', position: 180 }]  BusinessPartnerFormOfAddress,
      @UI.fieldGroup: [{ qualifier: 'General', position: 190 }]  NFPartnerIsNaturalPerson,
      @UI.fieldGroup: [{ qualifier: 'General', position: 200 }]  IsOneTimeAccount,
      @UI.fieldGroup: [{ qualifier: 'General', position: 210 }]  IsCompetitor,
      @UI.fieldGroup: [{ qualifier: 'General', position: 220 }]  IsSalesProspect,
      @UI.fieldGroup: [{ qualifier: 'General', position: 230 }]  IsConsumer,
      @UI.fieldGroup: [{ qualifier: 'General', position: 240 }]  TradingPartner,
      @UI.fieldGroup: [{ qualifier: 'General', position: 250 }]
      @Search.defaultSearchElement: true
      SortField,
      @UI.fieldGroup: [{ qualifier: 'General', position: 260 }]  BusinessType,
      @UI.fieldGroup: [{ qualifier: 'General', position: 270 }]  IndustryType,
      @UI.fieldGroup: [{ qualifier: 'General', position: 280 }]  IsBusinessPurposeCompleted,
 
      /* ---------- Address ---------- */
      @UI.fieldGroup: [{ qualifier: 'Address', position: 10 }]   AddressID,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 20 }]   StreetName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 30 }]   BPAddrStreetName,
      @UI: { lineItem: [{ position: 40 }], selectionField: [{ position: 30 }], fieldGroup: [{ qualifier: 'Address', position: 40 }] }
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportFilterVH', element: 'CityName' }, distinctValues: true, additionalBinding: [{ localElement: 'Country', element: 'Country', usage: #FILTER }] }]
      CityName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 50 }]   BPAddrCityName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 60 }]   DistrictName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 70 }]   POBoxDeviatingCityName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 80 }]   PostalCode,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 90 }]   County,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 100 }]  CityCode,
      @UI: { lineItem: [{ position: 50 }], selectionField: [{ position: 40 }], fieldGroup: [{ qualifier: 'Address', position: 110 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportFilterVH', element: 'Region' }, distinctValues: true, additionalBinding: [{ localElement: 'Country', element: 'Country', usage: #FILTER }] }]
      Region,
      @UI.hidden: true                                            RegionName,
      @UI: { lineItem: [{ position: 60 }], selectionField: [{ position: 50 }], fieldGroup: [{ qualifier: 'Address', position: 120 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportFilterVH', element: 'Country' }, distinctValues: true }]
      Country,
      @UI.hidden: true                                            CountryName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 130 }]  AddressSearchTerm1,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 140 }]  AddressSearchTerm2,
      @UI: { lineItem: [{ position: 70 }], fieldGroup: [{ qualifier: 'Address', position: 150 }] }
      TelephoneNumber1,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 160 }]  TelephoneNumber2,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 170 }]  FaxNumber,
      @EndUserText.label: 'Email ID'
      @UI: { lineItem: [{ position: 75, label: 'Email ID' }], fieldGroup: [{ qualifier: 'Address', position: 175, label: 'Email ID' }] }
      EmailAddress,
      // TODO Contact Person: uncomment together with ZI_CustomerReport
      // @EndUserText.label: 'Contact Person'
      // @UI: { lineItem: [{ position: 72, label: 'Contact Person' }], fieldGroup: [{ qualifier: 'Address', position: 177, label: 'Contact Person' }] }
      // ContactPersonName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 180 }]  ExpressTrainStationName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 190 }]  TrainStationName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 200 }]  InternationalLocationNumber1,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 210 }]  InternationalLocationNumber2,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 220 }]  InternationalLocationNumber3,
 
      /* ---------- Tax ---------- */
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 10 }]       VATRegistration,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 20 }]       VATLiability,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 30 }]       TaxNumberType,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 40 }]       TaxNumber1,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 50 }]       TaxNumber2,
      @UI: { lineItem: [{ position: 80, label: 'GSTIN' }], fieldGroup: [{ qualifier: 'Tax', position: 60 }] }
      @Search.defaultSearchElement: true
      TaxNumber3,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 70 }]       TaxNumber4,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 80 }]       TaxNumber5,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 90 }]       TaxNumber6,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 100 }]      TaxJurisdiction,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 110 }]      ResponsibleType,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 120 }]      FiscalAddress,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 130 }]      TaxInvoiceRepresentativeName,
 
      /* ---------- Blocks / Status ---------- */
      @UI: { lineItem: [{ position: 90 }], selectionField: [{ position: 60 }], fieldGroup: [{ qualifier: 'Status', position: 10 }] }
      DeletionIndicator,
      @UI: { lineItem: [{ position: 100 }], selectionField: [{ position: 70 }], fieldGroup: [{ qualifier: 'Status', position: 20 }] }
      PostingIsBlocked,
      @UI: { lineItem: [{ position: 110 }], selectionField: [{ position: 80 }], fieldGroup: [{ qualifier: 'Status', position: 30 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportFilterVH', element: 'DeliveryIsBlocked' }, distinctValues: true }]
      DeliveryIsBlocked,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 40 }]    BillingIsBlockedForCustomer,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 50 }]    OrderIsBlockedForCustomer,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 60 }]    PaymentIsBlockedForCustomer,
 
      /* ---------- Sales & Payment ---------- */
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 10 }]     Industry,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 20 }]     IndustryCode1,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 30 }]     IndustryCode2,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 40 }]     IndustryCode3,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 50 }]     IndustryCode4,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 60 }]     IndustryCode5,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 70 }]     NielsenRegion,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 80 }]     DeliveryDateTypeRule,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 90 }]     CustomerHasUnloadingPoint,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 100 }]    CustomerWorkingTimeCalendar,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 110 }]    CustomerConditionGroup1,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 120 }]    CustomerConditionGroup2,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 130 }]    CustomerConditionGroup3,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 140 }]    CustomerConditionGroup4,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 150 }]    CustomerConditionGroup5,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 160 }]    AlternativePayerAccount,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 170 }]    AlternativePayeeIsAllowed,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 180 }]    DataMediumExchangeIndicator,
      @UI.fieldGroup: [{ qualifier: 'Sales', position: 190 }]    PaymentReason,
 
      /* ---------- Brazil / Taiwan ---------- */
      @UI.fieldGroup: [{ qualifier: 'Regional', position: 10 }]  BR_SUFRAMACode,
      @UI.fieldGroup: [{ qualifier: 'Regional', position: 20 }]  BR_ICMSTaxPayerType,
      @UI.fieldGroup: [{ qualifier: 'Regional', position: 30 }]  TW_CollvBillingIsSupported,
 
      /* ---------- Free Defined Attributes ---------- */
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 10 }]  FreeDefinedAttribute01,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 20 }]  FreeDefinedAttribute02,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 30 }]  FreeDefinedAttribute03,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 40 }]  FreeDefinedAttribute04,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 50 }]  FreeDefinedAttribute05,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 60 }]  FreeDefinedAttribute06,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 70 }]  FreeDefinedAttribute07,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 80 }]  FreeDefinedAttribute08,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 90 }]  FreeDefinedAttribute09,
      @UI.fieldGroup: [{ qualifier: 'FreeAttr', position: 100 }] FreeDefinedAttribute10,
 
      /* ---------- Data Controllers ---------- */
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 10 }]  DataControllerSet,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 20 }]  DataController1,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 30 }]  DataController2,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 40 }]  DataController3,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 50 }]  DataController4,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 60 }]  DataController5,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 70 }]  DataController6,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 80 }]  DataController7,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 90 }]  DataController8,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 100 }] DataController9,
      @UI.fieldGroup: [{ qualifier: 'DataCtrl', position: 110 }] DataController10,
 
      /* ---------- Admin ---------- */
      @UI: { selectionField: [{ position: 90 }], fieldGroup: [{ qualifier: 'Admin', position: 10 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_CustomerReportFilterVH', element: 'CreatedByUser' }, distinctValues: true }]
      CreatedByUser,
      @UI: { lineItem: [{ position: 120 }], selectionField: [{ position: 100 }], fieldGroup: [{ qualifier: 'Admin', position: 20 }] }
      CreationDate,
 
      /* ---------- Company code (first) ---------- */
      @EndUserText.label: 'Company Code'
      @UI.lineItem: [{ position: 130, label: 'Company Code' }]
      CompanyCode,
      @EndUserText.label: 'Reconciliation Account'
      @UI.lineItem: [{ position: 140, label: 'Reconciliation Account' }]
      ReconciliationAccount,
      @EndUserText.label: 'No. of Company Codes'
      NumberOfCompanyCodes,
 
      /* ---------- Consignee / Ship-to (first) ---------- */
      @EndUserText.label: 'Consignee (Ship-to) Code'
      @UI.lineItem: [{ position: 150, label: 'Consignee (Ship-to) Code' }]
      ShipToParty,
      @UI.hidden: true
      ShipToPartyName,
      @EndUserText.label: 'No. of Ship-to Codes'
      @UI.lineItem: [{ position: 160, label: 'No. of Ship-to Codes' }]
      NumberOfShipToParties,
 
      /* Associations: tables on the object page */
      _Company,
      _ShipTo
}
