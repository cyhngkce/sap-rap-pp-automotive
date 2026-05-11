@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Shift - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAUTO_R_Shift
  as select from zauto_md_shift
  association [1..1] to ZAUTO_R_WorkCenter as _WorkCenter
    on $projection.WorkcenterUuid = _WorkCenter.WorkcenterUuid
{
  key shift_uuid        as ShiftUuid,
      shift_id          as ShiftId,
      shift_name        as ShiftName,
      workcenter_uuid   as WorkcenterUuid,

      start_time        as StartTime,
      end_time          as EndTime,
      working_hours     as WorkingHours,
      valid_days        as ValidDays,
      is_active         as IsActive,

      created_by        as CreatedBy,
      created_at        as CreatedAt,
      last_changed_by   as LastChangedBy,
      last_changed_at   as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _WorkCenter
}
