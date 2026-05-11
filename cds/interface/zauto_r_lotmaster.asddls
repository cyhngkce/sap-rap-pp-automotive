@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lot Master - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAUTO_R_LotMaster as select from zauto_pp_lot
  association [0..1] to ZAUTO_R_Material as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
  composition [0..*] of ZAUTO_R_LotMovement as _Movement
  association [0..1] to ZAUTO_R_PROD     as _Plan
    on $projection.PlanUuid = _Plan.PlanUuid
{
  key lot_uuid              as LotUuid,
      lot_number            as LotNumber,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,
      order_uuid            as OrderUuid,
      plan_uuid             as PlanUuid,

      @Semantics.quantity.unitOfMeasure: 'LotUom'
      quantity              as Quantity,
      lot_uom               as LotUom,

      production_date       as ProductionDate,
      expiry_date           as ExpiryDate,
      status                as Status,
      
      case status
        when 'ACTIVE'   then 3
        when 'CONSUMED' then 0
        when 'EXPIRED'  then 1
        when 'BLOCKED'  then 2
        else                 0
      end                   as StatusCriticality,
      
      notes                 as Notes,

      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,

      _Material,
      _Plan,
      _Movement
}
