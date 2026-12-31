@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report'
@Search.searchable: true
@ObjectModel.semanticKey: ['Supplier']
@UI.headerInfo: {
  typeName:       'Supplier',
  typeNamePlural: 'Suppliers',
  title:          { type: #STANDARD, value: 'SupplierName' },
  description:    { type: #STANDARD, value: 'Supplier' }
}
define root view entity ZC_SupplierReport
  provider contract transactional_query
  as projection on ZI_SupplierReport
{
      @UI.facet: [
        { id: 'General',  purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'General',                  targetQualifier: 'General',  position: 10  },
        { id: 'Address',  purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Address & Communication',  targetQualifier: 'Address',  position: 20  },
        { id: 'FullAddr', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Complete Address (all fields)', targetQualifier: 'FullAddr', position: 21 },
        { id: 'BankTab', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Bank Details', targetElement: '_Bank', position: 22 },
        { id: 'IdentGrp', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Identification - Organizational Data', targetQualifier: 'Ident', position: 12 },
        { id: 'IdentTab', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Identification Numbers', targetElement: '_Ident', position: 14 },
        { id: 'TaxNoTab', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Tax Numbers (BP)', targetElement: '_TaxNum', position: 16 },
        { id: 'CompTab', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Company Code Data', targetElement: '_Company', position: 24 },
        { id: 'WhtTab', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Withholding Tax', targetElement: '_WhTax', position: 26 },
        { id: 'PorgTab', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Purchasing Organization Data', targetElement: '_PurOrg', position: 28 },
        { id: 'Tax',      purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Tax',                      targetQualifier: 'Tax',      position: 30  },
        { id: 'India',    purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'India (PAN / GST)',        targetQualifier: 'India',    position: 40  },
        { id: 'Status',   purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Blocks & Status',          targetQualifier: 'Status',   position: 50  },
        { id: 'Purch',    purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Purchasing & Logistics',   targetQualifier: 'Purch',    position: 60  },
        { id: 'Payment',  purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Payment',                  targetQualifier: 'Payment',  position: 70  },
        { id: 'Intl',     purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Other Countries (UK/AU/BR)', targetQualifier: 'Intl',   position: 80  },
        { id: 'DataCtrl', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Data Controllers',         targetQualifier: 'DataCtrl', position: 90  },
        { id: 'Admin',    purpose: #STANDARD, type: #FIELDGROUP_REFERENCE, label: 'Administration',           targetQualifier: 'Admin',    position: 100 }
      ]
      @UI: { lineItem: [{ position: 10 }], selectionField: [{ position: 10 }], fieldGroup: [{ qualifier: 'General', position: 10 }] }
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_SupplierReportVH', element: 'Supplier' } }]
  key Supplier,

      /* ---------- General ---------- */
      @UI: { lineItem: [{ position: 20 }], selectionField: [{ position: 15 }], fieldGroup: [{ qualifier: 'General', position: 20 }] }
      // No @Search here: SupplierName is a calculated field in I_Supplier,
      // and HANA cannot run CONTAINS on an expression (this caused the dump).
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_SupplierReportVH', element: 'SupplierName' } }]
      SupplierName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 30 }]   SupplierFullName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 40 }]   BPSupplierName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 50 }]   BPSupplierFullName,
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
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_SupplierReportFilterVH', element: 'SupplierAccountGroup' }, distinctValues: true }]
      SupplierAccountGroup,
      @UI.hidden: true                                            AccountGroupName,
      @UI.fieldGroup: [{ qualifier: 'General', position: 130 }]  ReferenceAccountGroup,
      @UI.fieldGroup: [{ qualifier: 'General', position: 140 }]  BusinessPartnerFormOfAddress,
      @UI.fieldGroup: [{ qualifier: 'General', position: 150 }]  FormOfAddress,
      @UI.fieldGroup: [{ qualifier: 'General', position: 160 }]  IsNaturalPerson,
      @UI.fieldGroup: [{ qualifier: 'General', position: 170 }]  BirthDate,
      @UI.fieldGroup: [{ qualifier: 'General', position: 180 }]  SupplierLanguage,
      @UI.fieldGroup: [{ qualifier: 'General', position: 190 }]  AuthorizationGroup,
      @UI.fieldGroup: [{ qualifier: 'General', position: 200 }]  SupplierCorporateGroup,
      @UI.fieldGroup: [{ qualifier: 'General', position: 210 }]  Customer,
      @UI.fieldGroup: [{ qualifier: 'General', position: 220 }]  Industry,
      @UI.fieldGroup: [{ qualifier: 'General', position: 230 }]  IndustryType,
      @UI.fieldGroup: [{ qualifier: 'General', position: 240 }]  BusinessType,
      @UI.fieldGroup: [{ qualifier: 'General', position: 250 }]  SupplierProfession,
      @UI.fieldGroup: [{ qualifier: 'General', position: 260 }]  TradingPartner,
      @UI.fieldGroup: [{ qualifier: 'General', position: 270 }]  IsOneTimeAccount,
      @UI.fieldGroup: [{ qualifier: 'General', position: 280 }]  AlternativePayeeAccountNumber,
      @UI.fieldGroup: [{ qualifier: 'General', position: 290 }]  AlternativePayeeIsAllowed,
      @UI.fieldGroup: [{ qualifier: 'General', position: 300 }]  SortField,
      @UI.fieldGroup: [{ qualifier: 'General', position: 310 }]  CreditorInformationNumber,
      @UI.fieldGroup: [{ qualifier: 'General', position: 320 }]  SuplrManufacturerExternalName,

      /* ---------- Address ---------- */
      @UI.fieldGroup: [{ qualifier: 'Address', position: 10 }]   AddressID,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 20 }]   StreetName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 30 }]   BPAddrStreetName,
      @UI: { lineItem: [{ position: 40 }], selectionField: [{ position: 30 }], fieldGroup: [{ qualifier: 'Address', position: 40 }] }
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_SupplierReportFilterVH', element: 'CityName' }, distinctValues: true, additionalBinding: [{ localElement: 'Country', element: 'Country', usage: #FILTER }] }]
      CityName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 50 }]   BPAddrCityName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 60 }]   DistrictName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 70 }]   POBoxDeviatingCityName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 80 }]   PostalCode,
      @UI: { lineItem: [{ position: 50 }], selectionField: [{ position: 40 }], fieldGroup: [{ qualifier: 'Address', position: 90 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_SupplierReportFilterVH', element: 'Region' }, distinctValues: true, additionalBinding: [{ localElement: 'Country', element: 'Country', usage: #FILTER }] }]
      Region,
      @UI.hidden: true                                            RegionName,
      @UI: { lineItem: [{ position: 60 }], selectionField: [{ position: 50 }], fieldGroup: [{ qualifier: 'Address', position: 100 }] }
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_SupplierReportFilterVH', element: 'Country' }, distinctValues: true }]
      Country,
      @UI.hidden: true                                            CountryName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 110 }]  AddressSearchTerm1,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 120 }]  AddressSearchTerm2,
      @UI: { lineItem: [{ position: 70 }], fieldGroup: [{ qualifier: 'Address', position: 130 }] }
      PhoneNumber1,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 140 }]  PhoneNumber2,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 150 }]  FaxNumber,
      @EndUserText.label: 'Email ID'
      @UI: { lineItem: [{ position: 75, label: 'Email ID' }], fieldGroup: [{ qualifier: 'Address', position: 155, label: 'Email ID' }] }
      EmailAddress,
      // TODO Contact Person: uncomment together with ZI_SupplierReport
      // @EndUserText.label: 'Contact Person'
      // @UI: { lineItem: [{ position: 72, label: 'Contact Person' }], fieldGroup: [{ qualifier: 'Address', position: 157, label: 'Contact Person' }] }
      // ContactPersonName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 160 }]  TrainStationName,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 170 }]  InternationalLocationNumber1,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 180 }]  InternationalLocationNumber2,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 190 }]  InternationalLocationNumber3,
      @UI.fieldGroup: [{ qualifier: 'Address', position: 200 }]  ConcatenatedInternationalLocNo,

      /* ---------- Complete standard address ---------- */
      @EndUserText.label: 'Full Name'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 10, label: 'Full Name' }] }
      AddresseeFullName,
      @EndUserText.label: 'Name 1'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 20, label: 'Name 1' }] }
      AddresseeName1,
      @EndUserText.label: 'Name 2'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 30, label: 'Name 2' }] }
      AddresseeName2,
      @EndUserText.label: 'Name 3'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 40, label: 'Name 3' }] }
      AddresseeName3,
      @EndUserText.label: 'Name 4'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 50, label: 'Name 4' }] }
      AddresseeName4,
      @EndUserText.label: 'Title'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 60, label: 'Title' }] }
      AddrFormOfAddress,
      @EndUserText.label: 'c/o Name'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 70, label: 'c/o Name' }] }
      CareOfName,
      @EndUserText.label: 'Street'
      @UI: { lineItem: [{ position: 32, label: 'Street' }], fieldGroup: [{ qualifier: 'FullAddr', position: 80, label: 'Street' }] }
      AddrStreetName,
      @EndUserText.label: 'House Number'
      @UI: { lineItem: [{ position: 33, label: 'House Number' }], fieldGroup: [{ qualifier: 'FullAddr', position: 90, label: 'House Number' }] }
      HouseNumber,
      @EndUserText.label: 'House Number Supplement'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 100, label: 'House Number Supplement' }] }
      HouseNumberSupplementText,
      @EndUserText.label: 'Street 2'
      @UI: { lineItem: [{ position: 34, label: 'Street 2' }], fieldGroup: [{ qualifier: 'FullAddr', position: 110, label: 'Street 2' }] }
      StreetPrefixName1,
      @EndUserText.label: 'Street 3'
      @UI: { lineItem: [{ position: 35, label: 'Street 3' }], fieldGroup: [{ qualifier: 'FullAddr', position: 120, label: 'Street 3' }] }
      StreetPrefixName2,
      @EndUserText.label: 'Street 4'
      @UI: { lineItem: [{ position: 36, label: 'Street 4' }], fieldGroup: [{ qualifier: 'FullAddr', position: 130, label: 'Street 4' }] }
      StreetSuffixName1,
      @EndUserText.label: 'Street 5'
      @UI: { lineItem: [{ position: 37, label: 'Street 5' }], fieldGroup: [{ qualifier: 'FullAddr', position: 140, label: 'Street 5' }] }
      StreetSuffixName2,
      @EndUserText.label: 'Building'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 150, label: 'Building' }] }
      Building,
      @EndUserText.label: 'Floor'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 160, label: 'Floor' }] }
      Floor,
      @EndUserText.label: 'Room Number'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 170, label: 'Room Number' }] }
      RoomNumber,
      @EndUserText.label: 'District'
      @UI: { lineItem: [{ position: 38, label: 'District' }], fieldGroup: [{ qualifier: 'FullAddr', position: 180, label: 'District' }] }
      AddrDistrictName,
      @EndUserText.label: 'Village'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 190, label: 'Village' }] }
      VillageName,
      @EndUserText.label: 'City'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 200, label: 'City' }] }
      AddrCityName,
      @EndUserText.label: 'Postal Code'
      @UI: { lineItem: [{ position: 45, label: 'Postal Code' }], fieldGroup: [{ qualifier: 'FullAddr', position: 210, label: 'Postal Code' }] }
      AddrPostalCode,
      @EndUserText.label: 'Company Postal Code'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 220, label: 'Company Postal Code' }] }
      CompanyPostalCode,
      @EndUserText.label: 'Region'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 230, label: 'Region' }] }
      AddrRegion,
      @EndUserText.label: 'County Code'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 240, label: 'County Code' }] }
      SecondaryRegion,
      @EndUserText.label: 'County'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 250, label: 'County' }] }
      SecondaryRegionName,
      @EndUserText.label: 'Township Code'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 260, label: 'Township Code' }] }
      TertiaryRegion,
      @EndUserText.label: 'Township'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 270, label: 'Township' }] }
      TertiaryRegionName,
      @EndUserText.label: 'Country'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 280, label: 'Country' }] }
      AddrCountry,
      @EndUserText.label: 'City Number'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 290, label: 'City Number' }] }
      CityNumber,
      @EndUserText.label: 'Street Number (City File)'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 300, label: 'Street Number (City File)' }] }
      Street,
      @EndUserText.label: 'PO Box'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 310, label: 'PO Box' }] }
      POBox,
      @EndUserText.label: 'PO Box Without Number'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 320, label: 'PO Box Without Number' }] }
      POBoxIsWithoutNumber,
      @EndUserText.label: 'PO Box Postal Code'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 330, label: 'PO Box Postal Code' }] }
      POBoxPostalCode,
      @EndUserText.label: 'PO Box Lobby'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 340, label: 'PO Box Lobby' }] }
      POBoxLobbyName,
      @EndUserText.label: 'PO Box City'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 350, label: 'PO Box City' }] }
      AddrPOBoxDeviatingCityName,
      @EndUserText.label: 'PO Box City Code'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 360, label: 'PO Box City Code' }] }
      POBoxDeviatingCityCode,
      @EndUserText.label: 'PO Box Region'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 370, label: 'PO Box Region' }] }
      POBoxDeviatingRegion,
      @EndUserText.label: 'PO Box Country'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 380, label: 'PO Box Country' }] }
      POBoxDeviatingCountry,
      @EndUserText.label: 'Delivery Service Type'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 390, label: 'Delivery Service Type' }] }
      DeliveryServiceTypeCode,
      @EndUserText.label: 'Delivery Service Number'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 400, label: 'Delivery Service Number' }] }
      DeliveryServiceNumber,
      @EndUserText.label: 'Street Undeliverable Reason'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 410, label: 'Street Undeliverable Reason' }] }
      StreetAddrNonDeliverableReason,
      @EndUserText.label: 'PO Box Undeliverable Reason'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 420, label: 'PO Box Undeliverable Reason' }] }
      POBoxAddrNonDeliverableReason,
      @EndUserText.label: 'Search Term 1'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 430, label: 'Search Term 1' }] }
      AddrAddressSearchTerm1,
      @EndUserText.label: 'Search Term 2'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 440, label: 'Search Term 2' }] }
      AddrAddressSearchTerm2,
      @EndUserText.label: 'Tax Jurisdiction'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 450, label: 'Tax Jurisdiction' }] }
      AddrTaxJurisdiction,
      @EndUserText.label: 'Transportation Zone'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 460, label: 'Transportation Zone' }] }
      TransportZone,
      @EndUserText.label: 'Time Zone'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 470, label: 'Time Zone' }] }
      AddressTimeZone,
      @EndUserText.label: 'Language'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 480, label: 'Language' }] }
      CorrespondenceLanguage,
      @EndUserText.label: 'Preferred Communication'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 490, label: 'Preferred Communication' }] }
      PrfrdCommMediumType,
      @EndUserText.label: 'Regional Structure Check Status'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 500, label: 'Regional Structure Check Status' }] }
      RegionalStructureCheckStatus,
      @EndUserText.label: 'Address Group'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 510, label: 'Address Group' }] }
      AddressGroup,
      @EndUserText.label: 'Address Type'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 520, label: 'Address Type' }] }
      AddressObjectType,
      @EndUserText.label: 'Address Created By'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 530, label: 'Address Created By' }] }
      AddressCreatedByUser,
      @EndUserText.label: 'Address Created On'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 540, label: 'Address Created On' }] }
      AddressCreatedOnDateTime,
      @EndUserText.label: 'Address Changed By'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 550, label: 'Address Changed By' }] }
      AddressChangedByUser,
      @EndUserText.label: 'Address Changed On'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 560, label: 'Address Changed On' }] }
      AddressChangedOnDateTime,
      @EndUserText.label: 'Website'
      @UI: { fieldGroup: [{ qualifier: 'FullAddr', position: 570, label: 'Website' }] }
      WebsiteURL,

      /* ---------- Identification (BP) ---------- */
      @EndUserText.label: 'Business Partner'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 10, label: 'Business Partner' }]
      BusinessPartner,
      @EndUserText.label: 'Legal Form'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 20, label: 'Legal Form' }]
      LegalForm,
      @EndUserText.label: 'Legal Entity'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 30, label: 'Legal Entity' }]
      LegalEntityOfOrganization,
      @EndUserText.label: 'Date Founded'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 40, label: 'Date Founded' }]
      OrganizationFoundationDate,
      @EndUserText.label: 'Liquidation Date'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 50, label: 'Liquidation Date' }]
      OrganizationLiquidationDate,
      @EndUserText.label: 'Int. Location No. 1'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 60, label: 'Int. Location No. 1' }]
      BPLocationNumber1,
      @EndUserText.label: 'Int. Location No. 2'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 70, label: 'Int. Location No. 2' }]
      BPLocationNumber2,
      @EndUserText.label: 'Check Digit'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 80, label: 'Check Digit' }]
      BPLocationCheckDigit,
      @EndUserText.label: 'Industry (BP)'
      @UI.fieldGroup: [{ qualifier: 'Ident', position: 90, label: 'Industry (BP)' }]
      BPIndustry,

      /* ---------- Tax ---------- */
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 10 }]       VATRegistration,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 20 }]       VATLiability,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 30 }]       TaxNumber1,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 40 }]       TaxNumber2,
      @UI: { lineItem: [{ position: 80, label: 'GSTIN' }], fieldGroup: [{ qualifier: 'Tax', position: 50 }] }
      @Search.defaultSearchElement: true
      TaxNumber3,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 60 }]       TaxNumber4,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 70 }]       TaxNumber5,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 80 }]       TaxNumber6,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 90 }]       TaxNumberType,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 100 }]      TaxNumberResponsible,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 110 }]      ResponsibleType,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 120 }]      TaxJurisdiction,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 130 }]      FiscalAddress,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 140 }]      TaxInvoiceRepresentativeName,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 150 }]      BPIsEqualizationTaxSubject,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 160 }]      SuplrTaxAuthorityAccountNumber,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 170 }]      SupplIsSocialInsuranceRegtrd,
      @UI.fieldGroup: [{ qualifier: 'Tax', position: 180 }]      SocialInsuranceActivityCode,

      /* ---------- India ---------- */
      @UI: { lineItem: [{ position: 90 }], fieldGroup: [{ qualifier: 'India', position: 10 }] }
      @Search.defaultSearchElement: true
      BusinessPartnerPanNumber,
      @EndUserText.label: 'MSME Registration Number'
      @UI: { lineItem: [{ position: 95, label: 'MSME Registration Number' }], fieldGroup: [{ qualifier: 'India', position: 20, label: 'MSME Registration Number' }] }
      MSMERegistrationNumber,
      @UI.fieldGroup: [{ qualifier: 'India', position: 30 }]     BPPanValidFromDate,
      @UI.fieldGroup: [{ qualifier: 'India', position: 40 }]     IN_GSTSupplierClassification,

      /* ---------- UK ---------- */
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 10 }]      UK_ContractorBusinessType,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 20 }]      UK_PartnerTradingName,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 30 }]      UK_PartnerTaxReference,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 40 }]      UK_VerificationStatus,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 50 }]      UK_VerificationNumber,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 60 }]      UK_CompanyRegistrationNumber,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 70 }]      UK_VerifiedTaxStatus,

      /* ---------- Australia ---------- */
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 80 }]      AU_PayerIsPayingToCarryOnEnt,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 90 }]      AU_IndividualIsUnder18,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 100 }]     AU_PaymentIsExceeding75,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 110 }]     AU_PaymentIsWhollyInputTaxed,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 120 }]     AU_PartnerIsSupplyWithoutGain,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 130 }]     AU_SupplierIsEntitledToABN,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 140 }]     AU_PaymentIsIncomeExempted,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 150 }]     AU_SupplyIsMadeAsPrivateHobby,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 160 }]     AU_SupplyMadeIsOfDmstcNature,

      /* ---------- Brazil ---------- */
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 170 }]     BR_TaxIsSplit,
      @UI.fieldGroup: [{ qualifier: 'Intl', position: 180 }]     BRSpcfcTaxBasePercentageCode,

      /* ---------- Blocks / Status ---------- */
      @UI.fieldGroup: [{ qualifier: 'Status', position: 10 }]    AccountIsBlockedForPosting,
      @UI: { lineItem: [{ position: 100 }], selectionField: [{ position: 60 }], fieldGroup: [{ qualifier: 'Status', position: 20 }] }
      PostingIsBlocked,
      @UI: { lineItem: [{ position: 110 }], selectionField: [{ position: 70 }], fieldGroup: [{ qualifier: 'Status', position: 30 }] }
      PurchasingIsBlocked,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 40 }]    PaymentIsBlockedForSupplier,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 50 }]    SupplierProcurementBlock,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 60 }]    DeletionIndicator,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 70 }]    SupplierCentralDeletionIsBlock,
      @UI.fieldGroup: [{ qualifier: 'Status', position: 80 }]    IsBusinessPurposeCompleted,

      /* ---------- Purchasing & Logistics ---------- */
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 10 }]     SupplierStandardCarrierAccess,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 20 }]     SupplierFwdAgentFreightGroup,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 30 }]     SupplierAgentProcedureGroup,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 40 }]     TranspServiceAgentStstcGrp,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 50 }]     SuplrCarrierConfirmIsExpected,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 60 }]     SuplrProofOfDelivRlvtCode,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 70 }]     IsToBeAcceptedAtOrigin,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 80 }]     SupplierIsSubRangeRelevant,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 90 }]     SupplierIsPlantRelevant,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 100 }]    SupplierPlant,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 110 }]    FactoryCalendar,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 120 }]    SupplierTransportationChain,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 130 }]    SupplierStagingTimeInDays,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 140 }]    SupplierSchedulingProcedure,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 150 }]    CollectiveNumberingIsRelevant,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 160 }]    SuplrQualityManagementSystem,
      @UI.fieldGroup: [{ qualifier: 'Purch', position: 170 }]    SuplrQltyInProcmtCertfnValidTo,

      /* ---------- Payment ---------- */
      @UI.fieldGroup: [{ qualifier: 'Payment', position: 10 }]   DataMediumExchangeIndicator,
      @UI.fieldGroup: [{ qualifier: 'Payment', position: 20 }]   DataExchangeInstructionKey,
      @UI.fieldGroup: [{ qualifier: 'Payment', position: 30 }]   PaytSlipWthRefSubscriber,
      @UI.fieldGroup: [{ qualifier: 'Payment', position: 40 }]   PaymentReason,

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
      @UI.fieldGroup: [{ qualifier: 'Admin', position: 10 }]     CreatedByUser,
      @UI: { lineItem: [{ position: 120 }], selectionField: [{ position: 80 }], fieldGroup: [{ qualifier: 'Admin', position: 20 }] }
      CreationDate,

      /* ---------- Bank (first bank ID) ---------- */
      @EndUserText.label: 'Bank Name'
      @UI.lineItem: [{ position: 130, label: 'Bank Name' }]
      BankName,
      @EndUserText.label: 'Bank Key / IFSC'
      @UI.lineItem: [{ position: 140, label: 'Bank Key / IFSC' }]
      BankNumber,
      @EndUserText.label: 'Bank Account Number'
      @UI.lineItem: [{ position: 150, label: 'Bank Account Number' }]
      BankAccount,
      @EndUserText.label: 'Account Holder'
      @UI.lineItem: [{ position: 160, label: 'Account Holder' }]
      BankAccountHolderName,
      @EndUserText.label: 'Bank ID'
      BankIdentification,
      @EndUserText.label: 'Bank Country'
      BankCountryKey,
      @EndUserText.label: 'No. of Bank Accounts'
      NumberOfBanks,

      /* ---------- Company code (first) ---------- */
      @EndUserText.label: 'Company Code'
      @UI.lineItem: [{ position: 170, label: 'Company Code' }]
      CompanyCode,
      @EndUserText.label: 'Reconciliation Account'
      @UI.lineItem: [{ position: 180, label: 'Reconciliation Account' }]
      ReconciliationAccount,
      @EndUserText.label: 'Payment Terms (FI)'
      @UI.lineItem: [{ position: 190, label: 'Payment Terms (FI)' }]
      PaymentTerms,
      @EndUserText.label: 'Withholding Tax Type'
      @UI.lineItem: [{ position: 200, label: 'Withholding Tax Type' }]
      WithholdingTaxType,
      @EndUserText.label: 'Withholding Tax Code'
      @UI.lineItem: [{ position: 210, label: 'Withholding Tax Code' }]
      WithholdingTaxCode,
      @EndUserText.label: 'No. of WHT Types'
      NumberOfWhTaxTypes,
      @EndUserText.label: 'No. of Company Codes'
      NumberOfCompanyCodes,

      /* ---------- Purchasing organization (first) ---------- */
      @EndUserText.label: 'Purchasing Organization'
      @UI.lineItem: [{ position: 220, label: 'Purchasing Organization' }]
      PurchasingOrganization,
      @EndUserText.label: 'Purchasing Group'
      @UI.lineItem: [{ position: 230, label: 'Purchasing Group' }]
      PurchasingGroup,
      @EndUserText.label: 'Incoterms'
      @UI.lineItem: [{ position: 240, label: 'Incoterms' }]
      IncotermsClassification,
      @EndUserText.label: 'Incoterms Location'
      @UI.lineItem: [{ position: 250, label: 'Incoterms Location' }]
      IncotermsLocation1,
      @EndUserText.label: 'Payment Terms (Purchasing)'
      @UI.lineItem: [{ position: 260, label: 'Payment Terms (Purchasing)' }]
      PurchasingPaymentTerms,
      @EndUserText.label: 'No. of Purchasing Orgs'
      NumberOfPurOrgs,

      /* Associations: tables on the object page */
      _Bank,
      _Company,
      _WhTax,
      _PurOrg,
      _Ident,
      _TaxNum
}
