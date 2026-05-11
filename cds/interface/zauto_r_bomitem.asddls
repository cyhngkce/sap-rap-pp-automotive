@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Item - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAUTO_R_BOMItem as select from zauto_pp_bom_itm
  association to parent ZAUTO_R_BOMHeader as _BOMHeader
    on $projection.BomUuid = _BOMHeader.BomUuid
  association [0..1] to ZAUTO_R_BOMItem as _ParentItem
    on $projection.ParentItemUuid = _ParentItem.ItemUuid
  association [0..1] to ZAUTO_R_Material  as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
{
  key item_uuid             as ItemUuid,
      item_number           as ItemNumber,
      bom_uuid              as BomUuid,
      parent_item_uuid      as ParentItemUuid,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,
      item_category         as ItemCategory,

      @Semantics.quantity.unitOfMeasure: 'ComponentUom'
      component_quantity    as ComponentQuantity,
      component_uom         as ComponentUom,

      scrap_percentage      as ScrapPercentage,
      is_critical           as IsCritical,
      is_active             as IsActive,
      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _BOMHeader,
      _ParentItem,
      _Material
}
