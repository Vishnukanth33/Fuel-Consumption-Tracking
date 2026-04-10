@EndUserText.label: 'Projection View for Fuel Tracker'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZCIT_PROJECTION_60
  provider contract transactional_query
  as projection on ZI_FuelTracker_M
{
  key FuelRecordUuid,
      VehicleId,
      FuelDate,
      LitersConsumed,
      UomLiters,
      TotalCost,
      CurrencyCode,
      LocalLastChangedAt,

      /* --- JUST PASS IT THROUGH HERE --- */
      StatusCriticality
}
