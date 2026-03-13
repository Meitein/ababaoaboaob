@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aufgabe 7'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZACHILLEUS_CustomerWithTravels as select from ZACHILLEUS_Customer
{
  key CustomerId,
  FirstName,
  LastName,
  Title,
  Street,
  PostalCode,
  City //,
//  _Travels
}
