@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'ABAP-CDS-03'

@Metadata.ignorePropagatedAnnotations: true

define view entity ZACHILLEUS_TravelWithCustomer
  as select from ZACHILLEUS_Travel   as t

    inner join   ZACHILLEUS_Customer as c on t.CustomerId = c.CustomerId

{
  key c.CustomerId,
  key t.TravelId,

      c.FirstName,
      c.LastName,
      c.Title,
      c.Street,
      c.PostalCode,
      c.City,
      c.CountryCode,
      t.AgencyId,
      t.CustomerId    as CustomerId2,
      t.BeginDate,
      t.EndDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'

      t.BookingFee,

      @Semantics.amount.currencyCode: 'CurrencyCode'

      t.TotalPrice,

      t.CurrencyCode,
      t.Description,
      t.Status
}

where c.CountryCode = 'DE'
