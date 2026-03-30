@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help für Connections'
@ObjectModel.usageType: {
  serviceQuality: #A,
  sizeCategory: #S,
  dataClass: #MASTER
}
@Search.searchable: true
define view entity ZI_99ConnectionVH
  as select from z99_connections
{
      @Search.defaultSearchElement: true
  key carrier_id    as CarrierID,

      @Search.defaultSearchElement: true
  key connection_id as ConnectionID,

      airport_from_id as AirportFrom,
      airport_to_id   as AirportTo,
      city_from       as CityFrom,
      city_to         as CityTo
}
