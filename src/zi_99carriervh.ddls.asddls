@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help für Carrier'
@ObjectModel.usageType: {
  serviceQuality: #A,
  sizeCategory: #S,
  dataClass: #MASTER
}
@Search.searchable: true
define view entity ZI_99CarrierVH
  as select from z99_carrier
{
      @Search.defaultSearchElement: true
  key carrier_id as CarrierID,

      @Search.defaultSearchElement: true
      name       as CarrierName
}
