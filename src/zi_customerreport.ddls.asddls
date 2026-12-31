@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer Report - Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
define root view entity ZI_CustomerReport
  as select from I_Customer as Cus
 
    // One row per customer: lowest company code and lowest ship-to code.
    // All rows are available through _Company and _ShipTo.
    left outer to one join ZI_CustomerReportCompanyKey as CompanyKey
      on CompanyKey.Customer = Cus.Customer
    left outer to one join ZI_CustomerReportCompany    as Company
      on  Company.Customer    = CompanyKey.Customer
      and Company.CompanyCode = CompanyKey.CompanyCode
 
    left outer to one join ZI_CustomerReportShipToKey  as ShipToKey
      on ShipToKey.Customer = Cus.Customer
    left outer to one join I_Customer                  as ShipToCus
      on ShipToCus.Customer = ShipToKey.ShipToParty
 
    // Reused from the supplier report: default email per address
    left outer to one join ZI_SupplierReportEmail      as Email
      on Email.AddressID = Cus.AddressID
 
  association [0..1] to I_CountryText              as _CountryText
    on  $projection.Country   = _CountryText.Country
    and _CountryText.Language = $session.system_language
 
  association [0..1] to I_RegionText               as _RegionText
    on  $projection.Country   = _RegionText.Country
    and $projection.Region    = _RegionText.Region
    and _RegionText.Language  = $session.system_language
 
  association [0..1] to I_CustomerAccountGroupText as _AccountGroupText
    on  $projection.CustomerAccountGroup = _AccountGroupText.CustomerAccountGroup
    and _AccountGroupText.Language       = $session.system_language
 
  association [0..*] to ZI_CustomerReportCompany   as _Company
    on $projection.Customer = _Company.Customer
 
  association [0..*] to ZI_CustomerReportShipTo    as _ShipTo
    on $projection.Customer = _ShipTo.Customer
{
      @ObjectModel.text.element: ['CustomerName']
  key Cus.Customer,
 
      /* ---------- General ---------- */
      @Semantics.text: true
      Cus.CustomerName,
      Cus.CustomerFullName,
      Cus.BPCustomerName,
      Cus.BPCustomerFullName,
      Cus.BusinessPartnerName1,
      Cus.BusinessPartnerName2,
      Cus.BusinessPartnerName3,
      Cus.BusinessPartnerName4,
      Cus.OrganizationBPName1,
      Cus.OrganizationBPName2,
      @ObjectModel.text.element: ['AccountGroupName']
      Cus.CustomerAccountGroup,
      _AccountGroupText.AccountGroupName as AccountGroupName,
      Cus.AuthorizationGroup,
      Cus.CustomerClassification,
      Cus.CustomerCorporateGroup,
      Cus.Supplier,
      Cus.Language,
      Cus.BusinessPartnerFormOfAddress,
      Cus.NFPartnerIsNaturalPerson,
      Cus.IsOneTimeAccount,
      Cus.IsCompetitor,
      Cus.IsSalesProspect,
      Cus.IsConsumer,
      Cus.TradingPartner,
      Cus.SortField,
      Cus.BusinessType,
      Cus.IndustryType,
      Cus.IsBusinessPurposeCompleted,
 
      /* ---------- Address ---------- */
      Cus.AddressID,
      Cus.StreetName,
      Cus.BPAddrStreetName,
      Cus.CityName,
      Cus.BPAddrCityName,
      Cus.DistrictName,
      Cus.POBoxDeviatingCityName,
      Cus.PostalCode,
      Cus.County,
      Cus.CityCode,
      @ObjectModel.text.element: ['RegionName']
      Cus.Region,
      _RegionText.RegionName             as RegionName,
      @ObjectModel.text.element: ['CountryName']
      Cus.Country,
      _CountryText.CountryName           as CountryName,
      Cus.AddressSearchTerm1,
      Cus.AddressSearchTerm2,
      Cus.TelephoneNumber1,
      Cus.TelephoneNumber2,
      Cus.FaxNumber,
      Email.EmailAddress                 as EmailAddress,
 
      // TODO Contact Person: put in your custom field's technical name, then
      // uncomment here and in ZC_CustomerReport.
      // Cus.<your_custom_field>         as ContactPersonName,
 
      Cus.ExpressTrainStationName,
      Cus.TrainStationName,
      Cus.InternationalLocationNumber1,
      Cus.InternationalLocationNumber2,
      Cus.InternationalLocationNumber3,
 
      /* ---------- Tax ---------- */
      Cus.VATRegistration,
      Cus.VATLiability,
      Cus.TaxNumberType,
      Cus.TaxNumber1,
      Cus.TaxNumber2,
      Cus.TaxNumber3,
      Cus.TaxNumber4,
      Cus.TaxNumber5,
      Cus.TaxNumber6,
      Cus.TaxJurisdiction,
      Cus.ResponsibleType,
      Cus.FiscalAddress,
      Cus.TaxInvoiceRepresentativeName,
 
      /* ---------- Blocks / Status ---------- */
      Cus.DeletionIndicator,
      Cus.PostingIsBlocked,
      Cus.DeliveryIsBlocked,
      Cus.BillingIsBlockedForCustomer,
      Cus.OrderIsBlockedForCustomer,
      Cus.PaymentIsBlockedForCustomer,
 
      /* ---------- Sales & Payment ---------- */
      Cus.Industry,
      Cus.IndustryCode1,
      Cus.IndustryCode2,
      Cus.IndustryCode3,
      Cus.IndustryCode4,
      Cus.IndustryCode5,
      Cus.NielsenRegion,
      Cus.DeliveryDateTypeRule,
      Cus.CustomerHasUnloadingPoint,
      Cus.CustomerWorkingTimeCalendar,
      Cus.CustomerConditionGroup1,
      Cus.CustomerConditionGroup2,
      Cus.CustomerConditionGroup3,
      Cus.CustomerConditionGroup4,
      Cus.CustomerConditionGroup5,
      Cus.AlternativePayerAccount,
      Cus.AlternativePayeeIsAllowed,
      Cus.DataMediumExchangeIndicator,
      Cus.PaymentReason,
 
      /* ---------- Brazil / Taiwan ---------- */
      Cus.BR_SUFRAMACode,
      Cus.BR_ICMSTaxPayerType,
      Cus.TW_CollvBillingIsSupported,
 
      /* ---------- Free Defined Attributes ---------- */
      Cus.FreeDefinedAttribute01,
      Cus.FreeDefinedAttribute02,
      Cus.FreeDefinedAttribute03,
      Cus.FreeDefinedAttribute04,
      Cus.FreeDefinedAttribute05,
      Cus.FreeDefinedAttribute06,
      Cus.FreeDefinedAttribute07,
      Cus.FreeDefinedAttribute08,
      Cus.FreeDefinedAttribute09,
      Cus.FreeDefinedAttribute10,
 
      /* ---------- Data Controllers ---------- */
      Cus.DataControllerSet,
      Cus.DataController1,
      Cus.DataController2,
      Cus.DataController3,
      Cus.DataController4,
      Cus.DataController5,
      Cus.DataController6,
      Cus.DataController7,
      Cus.DataController8,
      Cus.DataController9,
      Cus.DataController10,
 
      /* ---------- Admin ---------- */
      Cus.CreatedByUser,
      Cus.CreationDate,
 
      /* ---------- Company code (first) ---------- */
      Company.CompanyCode                as CompanyCode,
      Company.ReconciliationAccount      as ReconciliationAccount,
      CompanyKey.NumberOfCompanyCodes    as NumberOfCompanyCodes,
 
      /* ---------- Consignee / Ship-to (first) ---------- */
      @ObjectModel.text.element: ['ShipToPartyName']
      ShipToKey.ShipToParty              as ShipToParty,
      ShipToCus.CustomerName             as ShipToPartyName,
      ShipToKey.NumberOfShipToParties    as NumberOfShipToParties,
 
      /* Associations */
      _Company,
      _ShipTo,
      _CountryText,
      _RegionText,
      _AccountGroupText
}
