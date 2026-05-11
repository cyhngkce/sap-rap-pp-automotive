@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock Ledger - Interface View'
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZAUTO_R_StockLedger as select from zauto_pp_stock
  association [0..1] to ZAUTO_R_Material as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
{
  key stock_uuid            as StockUuid,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,

      total_quantity        as TotalQuantity,
      reserved_quantity     as ReservedQuantity,
      free_quantity         as FreeQuantity,
      stock_uom             as StockUom,

      last_movement_date    as LastMovementDate,
      storage_location      as StorageLocation,
      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Material
}
