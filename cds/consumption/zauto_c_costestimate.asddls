@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cost Estimate - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'Maliyet Tahmini',
  typeNamePlural: 'Maliyet Tahminleri',
  title: { type: #STANDARD, value: 'CostNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define view entity ZAUTO_C_CostEstimate
  as projection on ZAUTO_R_CostEstimate
{
      @UI.facet: [{ id: 'CostInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Maliyet Detayları', position: 10 }]

  key CostUuid,
      PlanUuid,
      MaterialUuid,

      @UI.lineItem:       [{ position: 10, label: 'Maliyet No' }]
      @UI.identification: [{ position: 10, label: 'Maliyet No' }]
      @UI.selectionField: [{ position: 10 }]
      CostNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @UI.identification: [{ position: 25, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.lineItem:       [{ position: 30, label: 'Malzeme Maliyeti' }]
      @UI.identification: [{ position: 30, label: 'Malzeme Maliyeti' }]
      MaterialCost,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.lineItem:       [{ position: 40, label: 'İşçilik Maliyeti' }]
      @UI.identification: [{ position: 40, label: 'İşçilik Maliyeti' }]
      LaborCost,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.identification: [{ position: 50, label: 'Genel Gider' }]
      OverheadCost,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.lineItem:       [{ position: 50, label: 'Toplam Maliyet' }]
      @UI.identification: [{ position: 60, label: 'Toplam Maliyet' }]
      TotalCost,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.identification: [{ position: 70, label: 'Gerçekleşen Maliyet' }]
      ActualCost,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.lineItem:       [{ position: 60, label: 'Sapma' }]
      @UI.identification: [{ position: 80, label: 'Maliyet Sapması' }]
      Variance,

      @Semantics.currencyCode: true
      Currency,

      @UI.lineItem:       [{ position: 70, label: 'Sapma %' }]
      @UI.identification: [{ position: 90, label: 'Sapma Oranı %' }]
      VariancePercentage,

      @UI.identification: [{ position: 100, label: 'Maliyet Tarihi' }]
      CostDate,

      @UI.lineItem:       [{ position: 80, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 110, label: 'Statü', criticality: 'StatusCriticality' }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,

      @UI.identification: [{ position: 120, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Plan     : redirected to parent ZAUTO_C_Prod,
      _Material : redirected to ZAUTO_C_Material
}
