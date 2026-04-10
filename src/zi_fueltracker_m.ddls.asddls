@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Fuel Tracker'
define root view entity ZI_FuelTracker_M
  as select from zfuel_track_d
{
  key fuel_record_uuid as FuelRecordUuid,
      vehicle_id       as VehicleId,
      fuel_date        as FuelDate,
      @Semantics.quantity.unitOfMeasure: 'UomLiters'
      liters_consumed  as LitersConsumed,
      uom_liters       as UomLiters,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_cost       as TotalCost,
      currency_code    as CurrencyCode,

      /* --- ADD THE CALCULATION HERE --- */
      case 
        when total_cost > 0 then 3 
        else 1 
      end as StatusCriticality,

      @Semantics.user.createdBy: true
      created_by       as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at       as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by  as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at  as LastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
