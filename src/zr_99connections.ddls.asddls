@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZCONNECTIONS'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_99CONNECTIONS
  as select from Z99_CONNECTIONS
{
  key carrier_id as CarrierID,
  key connection_id as ConnectionID,
  airport_from_id as AirportFromID,
  airport_to_id as AirportToID,
  city_from as CityFrom,
  city_to as CityTo,
  country_from as CountryFrom,
  country_to as CountryTo,
  departure_time as DepartureTime,
  arrival_time as ArrivalTime,
  flight_duration as FlightDuration,
  distance as Distance,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_UnitOfMeasureStdVH', 
    entity.element: 'UnitOfMeasure', 
    useForValidation: true
  } ]
  distance_unit as DistanceUnit,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
