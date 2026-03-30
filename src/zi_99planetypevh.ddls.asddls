@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help für Flugzeugtyp'
@ObjectModel.usageType: {
  serviceQuality: #A,
  sizeCategory: #S,
  dataClass: #MASTER
}
@Search.searchable: true
define view entity ZI_99PlaneTypeVH
  as select distinct from z99_flights
{
      @Search.defaultSearchElement: true
  key plane_type_id as PlaneTypeID
}
