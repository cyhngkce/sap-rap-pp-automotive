@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Work Center - Interface View'
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZAUTO_R_WorkCenter as select from zauto_md_workctr
  association [0..*] to ZAUTO_R_Machine as _Machine
    on $projection.WorkcenterUuid = _Machine.WorkcenterUuid
{
  key workcenter_uuid   as WorkcenterUuid,
      workcenter_id     as WorkcenterId,
      workcenter_name   as WorkcenterName,
      plant             as Plant,
      capacity          as Capacity,
      capacity_uom      as CapacityUom,
      cost_per_hour     as CostPerHour,
      currency          as Currency,
      valid_from        as ValidFrom,
      valid_to          as ValidTo,
      is_active         as IsActive,
      created_by        as CreatedBy,
      created_at        as CreatedAt,
      last_changed_by   as LastChangedBy,
      last_changed_at   as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Machine
}
