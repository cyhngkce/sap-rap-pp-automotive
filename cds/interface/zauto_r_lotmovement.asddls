@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lot Movement - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAUTO_R_LotMovement
  as select from zauto_pp_lot_mov

  association        to parent ZAUTO_R_LotMaster as _Lot
                       on $projection.LotUuid = _Lot.LotUuid

  association [0..1] to ZAUTO_R_Material         as _Material
                       on $projection.MaterialUuid = _Material.MaterialUuid

{
  key movement_uuid          as MovementUuid,
      movement_number        as MovementNumber,
      lot_uuid               as LotUuid,
      material_uuid          as MaterialUuid,
      material_code          as MaterialCode,
      movement_type          as MovementType,
      
      case movement_type
        when 'PRODUCED' then 3
        when 'RECEIVED' then 3
        when 'CONSUMED' then 5
        when 'ISSUED'   then 5
        when 'ADJUSTED' then 2
        else                 0
      end                   as MovementTypeCriticality,
      
      movement_date          as MovementDate,
      movement_time          as MovementTime,

      @Semantics.quantity.unitOfMeasure: 'MovementUom'
      movement_quantity      as MovementQuantity,
      movement_uom           as MovementUom,

      reference_uuid         as ReferenceUuid,
      notes                  as Notes,

      @Semantics.user.createdBy: true
      created_by             as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at             as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by        as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at        as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at  as LocalLastChangedAt,

      _Lot,
      _Material
}
