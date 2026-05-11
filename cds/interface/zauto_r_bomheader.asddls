@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Header - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAUTO_R_BOMHeader as select from zauto_pp_bom_hdr
  composition [0..*] of ZAUTO_R_BOMItem as _BOMItem
  association [0..1] to ZAUTO_R_Material as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
{
  key bom_uuid            as BomUuid,
      bom_number          as BomNumber,
      material_uuid       as MaterialUuid,
      material_code       as MaterialCode,

      valid_from          as ValidFrom,
      valid_to            as ValidTo,

      @Semantics.quantity.unitOfMeasure: 'BaseUom'
      base_quantity       as BaseQuantity,
      base_uom            as BaseUom,

      status              as Status,
      notes               as Notes,

      created_by          as CreatedBy,
      created_at          as CreatedAt,
      last_changed_by     as LastChangedBy,
      last_changed_at     as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _BOMItem,
      _Material
}
