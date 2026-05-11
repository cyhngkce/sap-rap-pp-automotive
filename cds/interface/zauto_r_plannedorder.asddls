@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Planned Order - Interface View'
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZAUTO_R_PlannedOrder
  as select from zauto_pp_planned
  association [0..1] to ZAUTO_R_Material as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
  association [0..1] to ZAUTO_R_DemandForecast as _Demand
    on $projection.DemandUuid = _Demand.DemandUuid
{
  key planned_order_uuid      as PlannedOrderUuid,
      planned_order_number    as PlannedOrderNumber,
      demand_uuid             as DemandUuid,
      mrp_run_uuid            as MrpRunUuid,
      material_uuid           as MaterialUuid,
      material_code           as MaterialCode,

      @Semantics.quantity.unitOfMeasure: 'PlannedUom'
      planned_quantity        as PlannedQuantity,
      planned_uom             as PlannedUom,

      suggested_start_date    as SuggestedStartDate,
      suggested_end_date      as SuggestedEndDate,

      status                  as Status,

      case status
        when 'OPEN'      then 2
        when 'CONVERTED' then 3
        when 'CANCELLED' then 1
        else                  0
      end                   as StatusCriticality,
      
      production_order_uuid   as ProductionOrderUuid,
      notes                   as Notes,

      created_by              as CreatedBy,
      created_at              as CreatedAt,
      last_changed_by         as LastChangedBy,
      last_changed_at         as LastChangedAt,
      local_last_changed_at   as LocalLastChangedAt,

      _Material,
      _Demand
}
