@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText.label: 'Flights Projection View'
@ObjectModel.sapObjectNodeType.name: 'ZFLIGHTS'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity ZC_99FLIGHTS
  provider contract transactional_query
  as projection on ZR_99FLIGHTS
{
  key FlightID,
      CarrierID,
      ConnectionID,
      FlightDate,
      Price,
      CurrencyCode,
      PlaneTypeID,
      SeatsMax,
      SeatsOccupied,

      @Semantics.user.createdBy: true
      CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      CreatedAt,
      @Semantics.user.lastChangedBy: true
      LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      LocalLastChangedAt
}
