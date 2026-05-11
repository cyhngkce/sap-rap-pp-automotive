@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Product Plan - Interface View'
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZAUTO_R_PROD as select from zauto_pp_prod
 composition [0..*] of ZAUTO_R_Order as _ProductionOrder
 composition [0..*] of ZAUTO_R_StockReservation as _Reservation
  association [0..1] to ZAUTO_R_Material  as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
 composition [0..*] of ZAUTO_R_CostEstimate as _CostEstimate
{
  key plan_uuid             as PlanUuid,
      plan_number           as PlanNumber,
      plan_title            as PlanTitle,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,

      planned_start_date    as PlannedStartDate,
      planned_end_date      as PlannedEndDate,

      status                as Status,

      case status
          when 'NEW'           then 0
          when 'IN_REVIEW'     then 2
          when 'APPROVED'      then 5
          when 'IN_PRODUCTION' then 3
          when 'COMPLETED'     then 3
          when 'REJECTED'      then 1
          when 'CANCELLED'     then 1
          else                       0
        end as StatusCriticality,

      rejection_reason      as RejectionReason,
      approved_by           as ApprovedBy,
      approved_at           as ApprovedAt,

      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _CostEstimate,
      _ProductionOrder,
      _Reservation,
      _Material
      
}
