@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Supplier Report - Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: { serviceQuality: #X, sizeCategory: #L, dataClass: #MASTER }
define root view entity ZI_SupplierReport
  as select from I_Supplier as Sup

    // One row per supplier: lowest company code / purch. org. / bank ID.
    // All rows are available through _Company, _WhTax, _PurOrg and _Bank.
    left outer to one join ZI_SupplierReportCompanyKey as CompanyKey
      on CompanyKey.Supplier = Sup.Supplier
    left outer to one join ZI_SupplierReportCompany    as Company
      on  Company.Supplier    = CompanyKey.Supplier
      and Company.CompanyCode = CompanyKey.CompanyCode

    left outer to one join ZI_SupplierReportWhTaxKey   as WhTaxKey
      on  WhTaxKey.Supplier    = CompanyKey.Supplier
      and WhTaxKey.CompanyCode = CompanyKey.CompanyCode
    left outer to one join ZI_SupplierReportWhTax      as WhTax
      on  WhTax.Supplier           = WhTaxKey.Supplier
      and WhTax.CompanyCode        = WhTaxKey.CompanyCode
      and WhTax.WithholdingTaxType = WhTaxKey.WithholdingTaxType

    left outer to one join ZI_SupplierReportPurOrgKey  as PurOrgKey
      on PurOrgKey.Supplier = Sup.Supplier
    left outer to one join ZI_SupplierReportPurOrg     as PurOrg
      on  PurOrg.Supplier               = PurOrgKey.Supplier
      and PurOrg.PurchasingOrganization = PurOrgKey.PurchasingOrganization

    left outer to one join ZI_SupplierReportBankKey    as BankKey
      on BankKey.Supplier = Sup.Supplier
    left outer to one join ZI_SupplierReportBank       as Bank
      on  Bank.Supplier           = BankKey.Supplier
      and Bank.BankIdentification = BankKey.BankIdentification

    left outer to one join ZI_SupplierReportEmail      as Email
      on Email.AddressID = Sup.AddressID

    // Complete standard address of the supplier (address number LFA1-ADRNR)
    left outer to one join I_OrganizationAddress       as Addr
      on  Addr.AddressID                 = Sup.AddressID
      and Addr.AddressPersonID           = ''
      and Addr.AddressRepresentationCode = ''
    left outer to one join I_AddressMainWebsiteURL     as Web
      on  Web.AddressID       = Sup.AddressID
      and Web.AddressPersonID = ''

    // Business partner general data (BP transaction, Identification tab)
    left outer to one join I_BusinessPartnerSupplier   as BPLink
      on BPLink.Supplier = Sup.Supplier
    left outer to one join I_BusinessPartner           as BPGen
      on BPGen.BusinessPartner = BPLink.BusinessPartner

  association [0..1] to I_CountryText              as _CountryText
    on  $projection.Country   = _CountryText.Country
    and _CountryText.Language = $session.system_language

  association [0..1] to I_RegionText               as _RegionText
    on  $projection.Country   = _RegionText.Country
    and $projection.Region    = _RegionText.Region
    and _RegionText.Language  = $session.system_language

  association [0..1] to I_SupplierAccountGroupText as _AccountGroupText
    on  $projection.SupplierAccountGroup = _AccountGroupText.SupplierAccountGroup
    and _AccountGroupText.Language       = $session.system_language

  association [0..*] to ZI_SupplierReportBank      as _Bank
    on $projection.Supplier = _Bank.Supplier

  association [0..*] to ZI_SupplierReportCompany   as _Company
    on $projection.Supplier = _Company.Supplier

  association [0..*] to ZI_SupplierReportWhTax     as _WhTax
    on $projection.Supplier = _WhTax.Supplier

  association [0..*] to ZI_SupplierReportPurOrg    as _PurOrg
    on $projection.Supplier = _PurOrg.Supplier

  association [0..*] to ZI_SupplierReportIdent     as _Ident
    on $projection.Supplier = _Ident.Supplier

  association [0..*] to ZI_SupplierReportTaxNum    as _TaxNum
    on $projection.Supplier = _TaxNum.Supplier
{
      @ObjectModel.text.element: ['SupplierName']
  key Sup.Supplier,

      /* ---------- General ---------- */
      @Semantics.text: true
      Sup.SupplierName,
      Sup.SupplierFullName,
      Sup.BPSupplierName,
      Sup.BPSupplierFullName,
      Sup.BusinessPartnerName1,
      Sup.BusinessPartnerName2,
      Sup.BusinessPartnerName3,
      Sup.BusinessPartnerName4,
      Sup.OrganizationBPName1,
      Sup.OrganizationBPName2,
      @ObjectModel.text.element: ['AccountGroupName']
      Sup.SupplierAccountGroup,
      _AccountGroupText.AccountGroupName as AccountGroupName,
      Sup.ReferenceAccountGroup,
      Sup.BusinessPartnerFormOfAddress,
      Sup.FormOfAddress,
      Sup.IsNaturalPerson,
      Sup.BirthDate,
      Sup.SupplierLanguage,
      Sup.AuthorizationGroup,
      Sup.SupplierCorporateGroup,
      Sup.Customer,
      Sup.Industry,
      Sup.IndustryType,
      Sup.BusinessType,
      Sup.SupplierProfession,
      Sup.TradingPartner,
      Sup.IsOneTimeAccount,
      Sup.AlternativePayeeAccountNumber,
      Sup.AlternativePayeeIsAllowed,
      Sup.SortField,
      Sup.CreditorInformationNumber,
      Sup.SuplrManufacturerExternalName,

      /* ---------- Address ---------- */
      Sup.AddressID,
      Sup.StreetName,
      Sup.BPAddrStreetName,
      Sup.CityName,
      Sup.BPAddrCityName,
      Sup.DistrictName,
      Sup.POBoxDeviatingCityName,
      Sup.PostalCode,
      @ObjectModel.text.element: ['RegionName']
      Sup.Region,
      _RegionText.RegionName             as RegionName,
      @ObjectModel.text.element: ['CountryName']
      Sup.Country,
      _CountryText.CountryName           as CountryName,
      Sup.AddressSearchTerm1,
      Sup.AddressSearchTerm2,
      Sup.PhoneNumber1,
      Sup.PhoneNumber2,
      Sup.FaxNumber,
      Email.EmailAddress                 as EmailAddress,

      // TODO Contact Person: put in your custom field's technical name, then
      // uncomment here and in ZC_SupplierReport.
      // Sup.<your_custom_field>         as ContactPersonName,

      Sup.TrainStationName,
      Sup.InternationalLocationNumber1,
      Sup.InternationalLocationNumber2,
      Sup.InternationalLocationNumber3,
      Sup.ConcatenatedInternationalLocNo,

      /* ---------- Complete standard address ---------- */
      Addr.AddresseeFullName                 as AddresseeFullName,
      Addr.AddresseeName1                    as AddresseeName1,
      Addr.AddresseeName2                    as AddresseeName2,
      Addr.AddresseeName3                    as AddresseeName3,
      Addr.AddresseeName4                    as AddresseeName4,
      Addr.FormOfAddress                     as AddrFormOfAddress,
      Addr.CareOfName                        as CareOfName,
      Addr.StreetName                        as AddrStreetName,
      Addr.HouseNumber                       as HouseNumber,
      Addr.HouseNumberSupplementText         as HouseNumberSupplementText,
      Addr.StreetPrefixName1                 as StreetPrefixName1,
      Addr.StreetPrefixName2                 as StreetPrefixName2,
      Addr.StreetSuffixName1                 as StreetSuffixName1,
      Addr.StreetSuffixName2                 as StreetSuffixName2,
      Addr.Building                          as Building,
      Addr.Floor                             as Floor,
      Addr.RoomNumber                        as RoomNumber,
      Addr.DistrictName                      as AddrDistrictName,
      Addr.VillageName                       as VillageName,
      Addr.CityName                          as AddrCityName,
      Addr.PostalCode                        as AddrPostalCode,
      Addr.CompanyPostalCode                 as CompanyPostalCode,
      Addr.Region                            as AddrRegion,
      Addr.SecondaryRegion                   as SecondaryRegion,
      Addr.SecondaryRegionName               as SecondaryRegionName,
      Addr.TertiaryRegion                    as TertiaryRegion,
      Addr.TertiaryRegionName                as TertiaryRegionName,
      Addr.Country                           as AddrCountry,
      Addr.CityNumber                        as CityNumber,
      Addr.Street                            as Street,
      Addr.POBox                             as POBox,
      Addr.POBoxIsWithoutNumber              as POBoxIsWithoutNumber,
      Addr.POBoxPostalCode                   as POBoxPostalCode,
      Addr.POBoxLobbyName                    as POBoxLobbyName,
      Addr.POBoxDeviatingCityName            as AddrPOBoxDeviatingCityName,
      Addr.POBoxDeviatingCityCode            as POBoxDeviatingCityCode,
      Addr.POBoxDeviatingRegion              as POBoxDeviatingRegion,
      Addr.POBoxDeviatingCountry             as POBoxDeviatingCountry,
      Addr.DeliveryServiceTypeCode           as DeliveryServiceTypeCode,
      Addr.DeliveryServiceNumber             as DeliveryServiceNumber,
      Addr.StreetAddrNonDeliverableReason    as StreetAddrNonDeliverableReason,
      Addr.POBoxAddrNonDeliverableReason     as POBoxAddrNonDeliverableReason,
      Addr.AddressSearchTerm1                as AddrAddressSearchTerm1,
      Addr.AddressSearchTerm2                as AddrAddressSearchTerm2,
      Addr.TaxJurisdiction                   as AddrTaxJurisdiction,
      Addr.TransportZone                     as TransportZone,
      Addr.AddressTimeZone                   as AddressTimeZone,
      Addr.CorrespondenceLanguage            as CorrespondenceLanguage,
      Addr.PrfrdCommMediumType               as PrfrdCommMediumType,
      Addr.RegionalStructureCheckStatus      as RegionalStructureCheckStatus,
      Addr.AddressGroup                      as AddressGroup,
      Addr.AddressObjectType                 as AddressObjectType,
      Addr.AddressCreatedByUser              as AddressCreatedByUser,
      Addr.AddressCreatedOnDateTime          as AddressCreatedOnDateTime,
      Addr.AddressChangedByUser              as AddressChangedByUser,
      Addr.AddressChangedOnDateTime          as AddressChangedOnDateTime,
      Web.UniformResourceIdentifier          as WebsiteURL,
      // Newer releases only. Uncomment if I_OrganizationAddress has them:
      // Addr.Village                        as Village,
      // Addr.DistrictNumber                 as DistrictNumber,
      // Addr.RegionalStructureGroup         as RegionalStructureGroup,

      /* ---------- Identification (BP) ---------- */
      BPGen.BusinessPartner                  as BusinessPartner,
      BPGen.LegalForm                        as LegalForm,
      BPGen.LegalEntityOfOrganization        as LegalEntityOfOrganization,
      BPGen.OrganizationFoundationDate       as OrganizationFoundationDate,
      BPGen.OrganizationLiquidationDate      as OrganizationLiquidationDate,
      BPGen.InternationalLocationNumber1     as BPLocationNumber1,
      BPGen.InternationalLocationNumber2     as BPLocationNumber2,
      BPGen.InternationalLocationNumber3     as BPLocationCheckDigit,
      BPGen.Industry                         as BPIndustry,

      /* ---------- Tax ---------- */
      Sup.VATRegistration,
      Sup.VATLiability,
      Sup.TaxNumber1,
      Sup.TaxNumber2,
      Sup.TaxNumber3,
      Sup.TaxNumber4,
      Sup.TaxNumber5,
      Sup.TaxNumber6,
      Sup.TaxNumberType,
      Sup.TaxNumberResponsible,
      Sup.ResponsibleType,
      Sup.TaxJurisdiction,
      Sup.FiscalAddress,
      Sup.TaxInvoiceRepresentativeName,
      Sup.BPIsEqualizationTaxSubject,
      Sup.SuplrTaxAuthorityAccountNumber,
      Sup.SupplIsSocialInsuranceRegtrd,
      Sup.SocialInsuranceActivityCode,

      /* ---------- India ---------- */
      Sup.BusinessPartnerPanNumber,
      // MSME number is maintained in the PAN reference field (LFA1-J_1IPANREF)
      Sup.BPPanReferenceNumber           as MSMERegistrationNumber,
      Sup.BPPanValidFromDate,
      Sup.IN_GSTSupplierClassification,

      /* ---------- UK ---------- */
      Sup.UK_ContractorBusinessType,
      Sup.UK_PartnerTradingName,
      Sup.UK_PartnerTaxReference,
      Sup.UK_VerificationStatus,
      Sup.UK_VerificationNumber,
      Sup.UK_CompanyRegistrationNumber,
      Sup.UK_VerifiedTaxStatus,

      /* ---------- Australia ---------- */
      Sup.AU_PayerIsPayingToCarryOnEnt,
      Sup.AU_IndividualIsUnder18,
      Sup.AU_PaymentIsExceeding75,
      Sup.AU_PaymentIsWhollyInputTaxed,
      Sup.AU_PartnerIsSupplyWithoutGain,
      Sup.AU_SupplierIsEntitledToABN,
      Sup.AU_PaymentIsIncomeExempted,
      Sup.AU_SupplyIsMadeAsPrivateHobby,
      Sup.AU_SupplyMadeIsOfDmstcNature,

      /* ---------- Brazil ---------- */
      Sup.BR_TaxIsSplit,
      Sup.BRSpcfcTaxBasePercentageCode,

      /* ---------- Blocks / Status ---------- */
      Sup.AccountIsBlockedForPosting,
      Sup.PostingIsBlocked,
      Sup.PurchasingIsBlocked,
      Sup.PaymentIsBlockedForSupplier,
      Sup.SupplierProcurementBlock,
      Sup.DeletionIndicator,
      Sup.SupplierCentralDeletionIsBlock,
      Sup.IsBusinessPurposeCompleted,

      /* ---------- Purchasing & Logistics ---------- */
      Sup.SupplierStandardCarrierAccess,
      Sup.SupplierFwdAgentFreightGroup,
      Sup.SupplierAgentProcedureGroup,
      Sup.TranspServiceAgentStstcGrp,
      Sup.SuplrCarrierConfirmIsExpected,
      Sup.SuplrProofOfDelivRlvtCode,
      Sup.IsToBeAcceptedAtOrigin,
      Sup.SupplierIsSubRangeRelevant,
      Sup.SupplierIsPlantRelevant,
      Sup.SupplierPlant,
      Sup.FactoryCalendar,
      Sup.SupplierTransportationChain,
      Sup.SupplierStagingTimeInDays,
      Sup.SupplierSchedulingProcedure,
      Sup.CollectiveNumberingIsRelevant,
      Sup.SuplrQualityManagementSystem,
      Sup.SuplrQltyInProcmtCertfnValidTo,

      /* ---------- Payment ---------- */
      Sup.DataMediumExchangeIndicator,
      Sup.DataExchangeInstructionKey,
      Sup.PaytSlipWthRefSubscriber,
      Sup.PaymentReason,

      /* ---------- Data Controllers ---------- */
      Sup.DataControllerSet,
      Sup.DataController1,
      Sup.DataController2,
      Sup.DataController3,
      Sup.DataController4,
      Sup.DataController5,
      Sup.DataController6,
      Sup.DataController7,
      Sup.DataController8,
      Sup.DataController9,
      Sup.DataController10,

      /* ---------- Admin ---------- */
      Sup.CreatedByUser,
      Sup.CreationDate,

      /* ---------- Bank (first bank ID) ---------- */
      Bank.BankIdentification            as BankIdentification,
      Bank.BankCountryKey                as BankCountryKey,
      Bank.BankName                      as BankName,
      Bank.BankNumber                    as BankNumber,
      Bank.BankAccount                   as BankAccount,
      Bank.BankAccountHolderName         as BankAccountHolderName,
      BankKey.NumberOfBanks              as NumberOfBanks,

      /* ---------- Company code (first) ---------- */
      Company.CompanyCode                as CompanyCode,
      Company.ReconciliationAccount      as ReconciliationAccount,
      Company.PaymentTerms               as PaymentTerms,
      WhTax.WithholdingTaxType           as WithholdingTaxType,
      WhTax.WithholdingTaxCode           as WithholdingTaxCode,
      WhTaxKey.NumberOfWhTaxTypes        as NumberOfWhTaxTypes,
      CompanyKey.NumberOfCompanyCodes    as NumberOfCompanyCodes,

      /* ---------- Purchasing organization (first) ---------- */
      PurOrg.PurchasingOrganization      as PurchasingOrganization,
      PurOrg.PurchasingGroup             as PurchasingGroup,
      PurOrg.IncotermsClassification     as IncotermsClassification,
      PurOrg.IncotermsLocation1          as IncotermsLocation1,
      PurOrg.PaymentTerms                as PurchasingPaymentTerms,
      PurOrgKey.NumberOfPurOrgs          as NumberOfPurOrgs,

      /* Associations */
      _Bank,
      _Company,
      _WhTax,
      _PurOrg,
      _Ident,
      _TaxNum,
      _CountryText,
      _RegionText,
      _AccountGroupText
}
