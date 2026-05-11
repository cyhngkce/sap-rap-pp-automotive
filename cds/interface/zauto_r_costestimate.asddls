@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cost Estimate - Interface View'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZAUTO_R_CostEstimate as select from zauto_pp_cost

  association        to parent ZAUTO_R_PROD as _Plan
                       on $projection.PlanUuid = _Plan.PlanUuid

  association [0..1] to ZAUTO_R_Material    as _Material
                       on $projection.MaterialUuid = _Material.MaterialUuid

{
  key cost_uuid             as CostUuid,
      cost_number           as CostNumber,
      plan_uuid             as PlanUuid,
      material_uuid         as MaterialUuid,
      material_code         as MaterialCode,

      @Semantics.amount.currencyCode: 'Currency'
      material_cost         as MaterialCost,
      @Semantics.amount.currencyCode: 'Currency'
      labor_cost            as LaborCost,
      @Semantics.amount.currencyCode: 'Currency'
      overhead_cost         as OverheadCost,
      @Semantics.amount.currencyCode: 'Currency'
      total_cost            as TotalCost,
      @Semantics.amount.currencyCode: 'Currency'
      actual_cost           as ActualCost,
      @Semantics.amount.currencyCode: 'Currency'
      variance              as Variance,
      currency              as Currency,

      variance_percentage   as VariancePercentage,
      cost_date             as CostDate,
      status                as Status,
      
      case status
        when 'DRAFT'     then 2
        when 'ESTIMATED' then 5
        when 'ACTUAL'    then 3
        else                  0
      end                   as StatusCriticality,
      
      notes                 as Notes,

      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      _Plan,
      _Material
}
