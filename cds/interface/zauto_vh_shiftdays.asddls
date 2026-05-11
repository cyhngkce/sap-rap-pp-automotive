@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Shift Valid Days Value Help'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAUTO_VH_ShiftDays
  as select from zauto_shift_days
{
  key valid_days  as ValidDays,
      description as Description
}
