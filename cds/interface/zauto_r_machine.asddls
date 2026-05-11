@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Machine - Interface View'
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZAUTO_R_Machine as select from zauto_md_machine
  association [1..1] to ZAUTO_R_WorkCenter as _WorkCenter
    on $projection.WorkcenterUuid = _WorkCenter.WorkcenterUuid
{
    key machine_uuid as MachineUuid,
    machine_id as MachineId,
    machine_name as MachineName,
    workcenter_uuid as WorkcenterUuid,
    max_capacity as MaxCapacity,
    capacity_uom as CapacityUom,
    setup_time as SetupTime,
    setup_time_uom as SetupTimeUom,
    status as Status,
    is_active as IsActive,
    created_by as CreatedBy,
    created_at as CreatedAt,
    last_changed_by as LastChangedBy,
    last_changed_at as LastChangedAt,
    local_last_changed_at as LocalLastChangedAt,
    _WorkCenter
}
