@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'ABAP-CDS-03'

@Metadata.ignorePropagatedAnnotations: true

define view entity ZACHILLEUS_TravelWithCustomer
  as select from ZACHILLEUS_Travel   as t

    inner join   ZACHILLEUS_Customer as c on t.CustomerId = c.CustomerId

{
  key t.TravelId,

      t.AgencyId,
      t.CustomerId,
      t.BeginDate,
      t.EndDate,

      @EndUserText.label: 'lalalal'
      @EndUserText.quickInfo: 'laalala'
      dats_days_between(t.BeginDate, t.EndDate)                                               as Duration,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      cast(currency_conversion(amount             => t.TotalPrice,
                               source_currency    => t.CurrencyCode,
                               target_currency    => cast('EUR' as abap.cuky),
                               exchange_rate_date => $session.system_date,
                               error_handling     => 'KEEP_UNCONVERTED') as /dmo/booking_fee) as BookingFee,

      @Semantics.amount.currencyCode: 'ConvertedCurrency'
      cast(currency_conversion(amount             => t.TotalPrice,
                               source_currency    => t.CurrencyCode,
                               target_currency    => cast('EUR' as abap.cuky),
                               exchange_rate_date => $session.system_date,
                               error_handling     => 'KEEP_UNCONVERTED') as /dmo/total_price) as TotalPrice,

      cast('EUR' as abap.cuky)                                                                as ConvertedCurrency,

      t.CurrencyCode,
      t.Description,
      t.Status,

      @EndUserText.label: 'Customer Name'
      @EndUserText.quickInfo: 'Customer Name'
      case when c.Title is initial
           then concat_with_space(c.FirstName, c.LastName, 1)
           else concat_with_space(c.Title, concat_with_space(c.FirstName, c.LastName, 1), 1)
      end                                                                                     as CustomerName,

      c.FirstName,
      c.LastName,
      c.Title,
      c.Street,
      c.PostalCode,
      c.City
}

where c.CountryCode = 'DE'
