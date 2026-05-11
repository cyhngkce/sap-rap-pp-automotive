@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Production Order - Interface View'
@Metadata.ignorePropagatedAnnotations: false
define view entity ZAUTO_R_Order as select from zauto_pp_order
  composition [0..*] of ZAUTO_R_OPRTN   as _Operation
  association to parent ZAUTO_R_PROD as _Plan
    on $projection.PlanUuid = _Plan.PlanUuid
  association [0..1] to ZAUTO_R_Material    as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
  association [0..1] to ZAUTO_R_WorkCenter  as _WorkCenter
    on $projection.WorkcenterUuid = _WorkCenter.WorkcenterUuid
{
  key order_uuid            as OrderUuid,
      order_number          as OrderNumber,
      plan_uuid             as PlanUuid,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,
      workcenter_uuid       as WorkcenterUuid,

      @Semantics.quantity.unitOfMeasure: 'OrderUom'
      order_quantity        as OrderQuantity,
      order_uom             as OrderUom,

      planned_start_date    as PlannedStartDate,
      planned_end_date      as PlannedEndDate,
      actual_start_date     as ActualStartDate,
      actual_end_date       as ActualEndDate,

      status                as Status,
      
      case status
        when 'NEW'           then 0
        when 'APPROVED'      then 5
        when 'IN_PRODUCTION' then 3
        when 'COMPLETED'     then 3
        when 'CANCELLED'     then 1
        else                       0
      end                   as StatusCriticality,
      
      completion_rate       as CompletionRate,
      lot_uuid              as LotUuid,
      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Operation,
      _Plan,
      _Material,
      _WorkCenter
      
}
