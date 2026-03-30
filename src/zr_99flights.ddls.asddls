@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZFLIGHTS'
@EndUserText.label: 'Flights Interface View'
define root view entity ZR_99FLIGHTS
  as select from z99_flights
{
  key flight_id         as FlightID,

      @Consumption.valueHelpDefinition: [{
        entity: {
          name: 'ZI_99CarrierVH',
          element: 'CarrierID'
        }
      }]
      carrier_id        as CarrierID,

      @Consumption.valueHelpDefinition: [{
        entity: {
          name: 'ZI_99ConnectionVH',
          element: 'ConnectionID'
        },
        additionalBinding: [{
          localElement: 'CarrierID',
          element: 'CarrierID',
          usage: #FILTER_AND_RESULT
        }]
      }]
      connection_id     as ConnectionID,

      flight_date       as FlightDate,
      price             as Price,

      @Consumption.valueHelpDefinition: [{
        entity: {
          name: 'I_CurrencyStdVH',
          element: 'Currency'
        },
        useForValidation: true
      }]
      currency_code     as CurrencyCode,

      @Consumption.valueHelpDefinition: [{
        entity: {
          name: 'ZI_99PlaneTypeVH',
          element: 'PlaneTypeID'
        }
      }]
      plane_type_id     as PlaneTypeID,

      seats_max         as SeatsMax,
      seats_occupied    as SeatsOccupied,

      @Semantics.user.createdBy: true
      created_by        as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at        as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by   as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at   as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
