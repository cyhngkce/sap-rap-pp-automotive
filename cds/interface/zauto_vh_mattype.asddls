@EndUserText.label: 'Material Type Value Help'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZAUTO_VH_MatType
  as select from zauto_mat_type
{
  key mat_type    as MatType,
      description as Description
}
