@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demand Forecast - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAUTO_R_DemandForecast
  as select from zauto_pp_demand
  association [0..1] to ZAUTO_R_Material as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
{
  key demand_uuid           as DemandUuid,
      demand_number         as DemandNumber,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,

      forecast_date         as ForecastDate,
      forecast_year         as ForecastYear,
      forecast_month        as ForecastMonth,

      @Semantics.quantity.unitOfMeasure: 'DemandUom'
      demand_quantity       as DemandQuantity,
      demand_uom            as DemandUom,

      demand_source         as DemandSource,
      status                as Status,
      
      case status
        when 'OPEN'      then 2
        when 'PROCESSED' then 3
        when 'CANCELLED' then 1
        else                  0
      end                   as StatusCriticality,
      
      mrp_run_uuid          as MrpRunUuid,
      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Material
}
