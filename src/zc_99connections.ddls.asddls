@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZCONNECTIONS'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_99CONNECTIONS
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_99CONNECTIONS
  association [1..1] to ZR_99CONNECTIONS as _BaseEntity on $projection.CARRIERID = _BaseEntity.CARRIERID and $projection.CONNECTIONID = _BaseEntity.CONNECTIONID
{
  key CarrierID,
  key ConnectionID,
  AirportFromID,
  AirportToID,
  CityFrom,
  CityTo,
  CountryFrom,
  CountryTo,
  DepartureTime,
  ArrivalTime,
  FlightDuration,
  Distance,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  DistanceUnit,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
