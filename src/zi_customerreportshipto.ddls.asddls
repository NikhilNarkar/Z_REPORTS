@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer Report - Consignee (Ship-to)'
define view entity ZI_CustomerReportShipTo
  as select from I_CustSalesPartnerFunc as PartnerFunc
    left outer to one join I_Customer as ShipTo
      on ShipTo.Customer = PartnerFunc.BPCustomerNumber
{
      @EndUserText.label: 'Customer'
  key PartnerFunc.Customer as Customer,
      @EndUserText.label: 'Sales Organization'
      @UI.lineItem: [{ position: 10, label: 'Sales Organization' }]
  key PartnerFunc.SalesOrganization as SalesOrganization,
      @EndUserText.label: 'Distribution Channel'
      @UI.lineItem: [{ position: 20, label: 'Distribution Channel' }]
  key PartnerFunc.DistributionChannel as DistributionChannel,
      @EndUserText.label: 'Division'
      @UI.lineItem: [{ position: 30, label: 'Division' }]
  key PartnerFunc.Division as Division,
      @EndUserText.label: 'Partner Counter'
      @UI.lineItem: [{ position: 40, label: 'Partner Counter' }]
  key PartnerFunc.PartnerCounter as PartnerCounter,
      @EndUserText.label: 'Consignee (Ship-to) Code'
      @UI.lineItem: [{ position: 50, label: 'Consignee (Ship-to) Code' }]
      PartnerFunc.BPCustomerNumber as ShipToParty,
      @EndUserText.label: 'Consignee Name'
      @UI.lineItem: [{ position: 60, label: 'Consignee Name' }]
      ShipTo.CustomerName as ShipToPartyName,
      @EndUserText.label: 'Consignee City'
      @UI.lineItem: [{ position: 70, label: 'Consignee City' }]
      ShipTo.CityName as ShipToCityName
}
where PartnerFunc.PartnerFunction = 'WE' // WE = ship-to party (shown as SH in English)
 