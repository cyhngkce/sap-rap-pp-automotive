@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock Reservation - Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZAUTO_R_StockReservation
  as select from zauto_pp_reserv
  association to parent ZAUTO_R_PROD as _Plan   
    on $projection.PlanUuid = _Plan.PlanUuid
  association [0..1] to ZAUTO_R_Material as _Material
    on $projection.MaterialUuid = _Material.MaterialUuid
{
  key reservation_uuid    as ReservationUuid,
      reservation_number  as ReservationNumber,
      plan_uuid           as PlanUuid,
      material_uuid       as MaterialUuid,
      material_code       as MaterialCode,

      @Semantics.quantity.unitOfMeasure: 'ReservedUom'
      reserved_quantity   as ReservedQuantity,
      reserved_uom        as ReservedUom,

      reservation_date    as ReservationDate,
      status              as Status,
      
      case status
        when 'PENDING'  then 0
        when 'RESERVED' then 2
        when 'CONSUMED' then 3
        when 'RELEASED' then 1
        else                 0
      end                   as StatusCriticality,
      
      notes               as Notes,

      created_by          as CreatedBy,
      created_at          as CreatedAt,
      last_changed_by     as LastChangedBy,
      last_changed_at     as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,
    
      _Plan,
      _Material
}
