@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Plant Value Help'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAUTO_VH_Plant
  as select from zauto_plant_vh
{
  key plant_id    as PlantId,
      description as Description
}
