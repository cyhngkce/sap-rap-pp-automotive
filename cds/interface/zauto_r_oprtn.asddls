@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Production Operation - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define  view entity ZAUTO_R_OPRTN as select from zauto_pp_oprtn
  association to parent ZAUTO_R_Order  as _ProductionOrder
    on $projection.OrderUuid = _ProductionOrder.OrderUuid
  association [0..1] to ZAUTO_R_PROD as _Plan
  on $projection.PlanUuid = _Plan.PlanUuid
  association [0..1] to ZAUTO_R_WorkCenter as _WorkCenter
    on $projection.WorkcenterUuid = _WorkCenter.WorkcenterUuid
  association [0..1] to ZAUTO_R_Machine    as _Machine
    on $projection.MachineUuid = _Machine.MachineUuid
{
  key operation_uuid        as OperationUuid,
      operation_number      as OperationNumber,
      order_uuid            as OrderUuid,
      plan_uuid             as PlanUuid,
      sequence_number       as SequenceNumber,

      operation_name        as OperationName,
      operation_type        as OperationType,

      workcenter_uuid       as WorkcenterUuid,
      machine_uuid          as MachineUuid,

      planned_start_date    as PlannedStartDate,
      planned_end_date      as PlannedEndDate,
      actual_start_date     as ActualStartDate,
      actual_end_date       as ActualEndDate,

      planned_duration      as PlannedDuration,
      actual_duration       as ActualDuration,
      duration_uom          as DurationUom,

      status                as Status,
      case status
        when 'NEW'           then 0
        when 'APPROVED'      then 5
        when 'IN_PRODUCTION' then 3
        when 'COMPLETED'     then 3
        when 'CANCELLED'     then 1
        else                       0
      end                   as StatusCriticality,
      
      capacity_percentage   as CapacityPercentage,
      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,
       
      _Plan,
      _ProductionOrder,
      _WorkCenter,
      _Machine
      

}
