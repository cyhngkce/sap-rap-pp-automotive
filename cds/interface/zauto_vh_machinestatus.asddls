@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Machine Status Value Help'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAUTO_VH_MachineStatus
  as select from zauto_vh_machine
{
  key status      as Status,
      description as Description
}
