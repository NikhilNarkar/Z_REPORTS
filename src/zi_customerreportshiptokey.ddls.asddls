@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Report - First Ship-to'
define view entity ZI_CustomerReportShipToKey
  as select from ZI_CustomerReportShipTo
{
  key Customer,
      min( ShipToParty )            as ShipToParty,
      count( distinct ShipToParty ) as NumberOfShipToParties
}
group by Customer
