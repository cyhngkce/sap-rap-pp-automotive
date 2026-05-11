@EndUserText.label: 'Production Operation - Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'Operasyon',
  typeNamePlural: 'Operasyonlar',
  title: { type: #STANDARD, value: 'OperationNumber' },
  description: { type: #STANDARD, value: 'OperationName' }
}
define view entity ZAUTO_C_OPRTN
  as projection on ZAUTO_R_OPRTN
{
      @UI.facet: [{ id: 'OperationInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Operasyon Detayları', position: 10 }]

  key OperationUuid,
      OrderUuid,
      PlanUuid,

      @UI.identification: [{ position: 5, label: 'İş Merkezi' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_WorkCenter', element: 'WorkcenterUuid' } }]
      WorkcenterUuid,

      @UI.identification: [{ position: 6, label: 'Makine' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Machine', element: 'MachineUuid' } }]
      MachineUuid,

      @UI.lineItem:       [{ position: 10, label: 'Operasyon No' }]
      @UI.identification: [{ position: 10, label: 'Operasyon No' }]
      OperationNumber,

      @UI.lineItem:       [{ position: 20, label: 'Operasyon Adı' }]
      @UI.identification: [{ position: 20, label: 'Operasyon Adı' }]
      OperationName,

      @UI.lineItem:       [{ position: 30, label: 'Tip' }]
      @UI.identification: [{ position: 30, label: 'Operasyon Tipi' }]
      OperationType as OpType,

      @UI.lineItem:       [{ position: 40, label: 'Sıra' }]
      @UI.identification: [{ position: 40, label: 'Sıra No' }]
      SequenceNumber,

      @UI.lineItem:       [{ position: 50, label: 'Başlangıç' }]
      @UI.identification: [{ position: 50, label: 'Planlanan Başlangıç' }]
      PlannedStartDate,

      @UI.lineItem:       [{ position: 60, label: 'Bitiş' }]
      @UI.identification: [{ position: 60, label: 'Planlanan Bitiş' }]
      PlannedEndDate,

      @UI.identification: [{ position: 65, label: 'Gerçek Başlangıç' }]
      ActualStartDate,

      @UI.identification: [{ position: 66, label: 'Gerçek Bitiş' }]
      ActualEndDate,

      @UI.lineItem:       [{ position: 70, label: 'Plan. Süre (Saat)' }]
      @UI.identification: [{ position: 70, label: 'Planlanan Süre' }]
      PlannedDuration,

      @UI.identification: [{ position: 75, label: 'Gerçek Süre' }]
      ActualDuration,

      @UI.identification: [{ position: 76, label: 'Süre Birimi' }]
      DurationUom,

      @UI.lineItem:       [{ position: 80, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 80, label: 'Statü', criticality: 'StatusCriticality'  }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,

      @UI.dataPoint: { visualization: #PROGRESS,
                       targetValue: 100,
                       criticalityCalculation: {
                         improvementDirection: #MINIMIZE,
                         deviationRangeLowValue: 80,
                         toleranceRangeLowValue: 60
                       }
                     }
      @UI.lineItem:       [{ position: 80, label: 'Kapasite %', type: #AS_DATAPOINT }]
      @UI.identification: [{ position: 80, label: 'Kapasite %' }]
      CapacityPercentage,

      @UI.identification: [{ position: 100, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _ProductionOrder  : redirected to parent ZAUTO_C_Order,
      _Plan   : redirected to ZAUTO_C_Prod,
      _WorkCenter : redirected to ZAUTO_C_WorkCenter,
      _Machine    : redirected to ZAUTO_C_Machine
} 
