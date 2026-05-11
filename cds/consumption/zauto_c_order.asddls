@EndUserText.label: 'Production Order - Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'Üretim Emri',
  typeNamePlural: 'Üretim Emirleri',
  title: { type: #STANDARD, value: 'OrderNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define view entity ZAUTO_C_Order
  as projection on ZAUTO_R_Order
{
      @UI.facet: [
        { id: 'OrderInfo', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
          label: 'Emir Detayları', position: 10 },
        { id: 'Operations', purpose: #STANDARD, type: #LINEITEM_REFERENCE,
          label: 'Operasyonlar', position: 20,
          targetElement: '_Operation' }
      ]

  key OrderUuid,
      PlanUuid,
      MaterialUuid,

      @UI.identification: [{ position: 5, label: 'İş Merkezi' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_WorkCenter', element: 'WorkcenterUuid' } }]
      WorkcenterUuid,

      @UI.lineItem:       [{ position: 10, label: 'Emir No' }]
      @UI.identification: [{ position: 10, label: 'Emir No' }]
      OrderNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @Semantics.quantity.unitOfMeasure: 'OrderUom'
      @UI.lineItem:       [{ position: 30, label: 'Miktar' }]
      @UI.identification: [{ position: 30, label: 'Miktar' }]
      OrderQuantity,

      @UI.identification: [{ position: 35, label: 'Birim' }]
      OrderUom,

      @UI.lineItem:       [{ position: 40, label: 'Başlangıç Tarihi' }]
      @UI.identification: [{ position: 40, label: 'Planlanan Başlangıç' }]
      PlannedStartDate,

      @UI.lineItem:       [{ position: 50, label: 'Bitiş Tarihi' }]
      @UI.identification: [{ position: 50, label: 'Planlanan Bitiş' }]
      PlannedEndDate,

      @UI.identification: [{ position: 55, label: 'Gerçek Başlangıç' }]
      ActualStartDate,

      @UI.identification: [{ position: 58, label: 'Gerçek Bitiş' }]
      ActualEndDate,

      @UI.lineItem:       [{ position: 70, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 60, label: 'Statü', criticality: 'StatusCriticality' }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,

      @UI.dataPoint: { visualization: #PROGRESS,
                       targetValue: 100,
                       criticalityCalculation: {
                         improvementDirection: #MAXIMIZE,
                         toleranceRangeLowValue: 80,
                         deviationRangeLowValue: 50
                       }
                     }
      @UI.lineItem:  [{ position: 80, label: 'Tamamlanma %',
                        type: #AS_DATAPOINT }]
      @UI.identification: [{ position: 90, label: 'Tamamlanma %' }]
      CompletionRate,

      LotUuid,

      @UI.identification: [{ position: 100, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Operation : redirected to composition child ZAUTO_C_OPRTN,
      _Plan      : redirected to parent ZAUTO_C_Prod,
      _Material   : redirected to ZAUTO_C_Material,
      _WorkCenter : redirected to ZAUTO_C_WorkCenter
}
