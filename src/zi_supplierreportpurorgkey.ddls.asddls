@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier Report - First Purch. Org.'
define view entity ZI_SupplierReportPurOrgKey
  as select from ZI_SupplierReportPurOrg
{
  key Supplier,
      min( PurchasingOrganization ) as PurchasingOrganization,
      count( * )                    as NumberOfPurOrgs
}
group by Supplier
