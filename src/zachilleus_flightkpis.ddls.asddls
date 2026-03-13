@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aufgabe 6'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZACHILLEUS_FlightKPIs
  with parameters P_City : /dmo/city
  as select from ZACHILLEUS_TravelWithCustomer
{
  key CustomerId,

      CustomerName,
      Street,
      PostalCode,
      City,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      sum(TotalPrice + BookingFee)    as TotalRevenue,

      CurrencyCode,
      avg(Duration as abap.dec(16,0)) as AverageDuration,
      count(distinct AgencyId)        as NumberOfDifferentAgencys
}

where City = $parameters.P_City

group by CustomerId,
         CustomerName,
         Street,
         PostalCode,
         City,
         CurrencyCode

having sum(TotalPrice + BookingFee) > 5000
