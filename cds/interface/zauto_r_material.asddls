@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Master - Interface View'
@Metadata.ignorePropagatedAnnotations: false

define root view entity ZAUTO_R_Material as select from zauto_md_mat
{
    key material_uuid as MaterialUuid,
    @ObjectModel.text.element: ['Description']
    material_code as MaterialCode,
    description as Description,
    material_type as MatType,
    base_uom as BaseUom,
    unit_price as UnitPrice,
    currency as Currency,
    lead_time_days as LeadTimeDays,
    min_stock_level as MinStockLevel,
    min_stock_uom as MinStockUom,
    is_active as IsActive,
    created_by as CreatedBy,
    created_at as CreatedAt,
    last_changed_by as LastChangedBy,
    last_changed_at as LastChangedAt,
    local_last_changed_at as LocalLastChangedAt
}
