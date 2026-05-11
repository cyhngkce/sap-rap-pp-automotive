@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Planned Order - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'Planlı Üretim Emri',
  typeNamePlural: 'Planlı Üretim Emirleri',
  title: { type: #STANDARD, value: 'PlannedOrderNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define root view entity ZAUTO_C_PlannedOrder
  provider contract transactional_query
  as projection on ZAUTO_R_PlannedOrder
{
      @UI.facet: [{ id: 'PlannedOrderInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Planlı Üretim Emri Detayları', position: 10 }]

  key PlannedOrderUuid,
      MaterialUuid,
      DemandUuid,
      MrpRunUuid,

      @UI.lineItem: [
      { position: 10, label: 'Sipariş No' },
      { type: #FOR_ACTION, dataAction: 'convertToOrder',
        label: 'Emire Dönüştür', position: 10 },
      { type: #FOR_ACTION, dataAction: 'runMRP',
        label: 'MRP Çalıştır', position: 20 }  
    ]
      @UI.identification: [{ position: 10, label: 'Sipariş No' },
                            { type: #FOR_ACTION, dataAction: 'convertToOrder',
                              label: 'Emire Dönüştür' }]
      @UI.selectionField: [{ position: 10 }]
      PlannedOrderNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @UI.lineItem:       [{ position: 30, label: 'Malzeme Adı' }]
      @UI.identification: [{ position: 30, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @Semantics.quantity.unitOfMeasure: 'PlannedUom'
      @UI.lineItem:       [{ position: 40, label: 'Miktar' }]
      @UI.identification: [{ position: 40, label: 'Planlanan Miktar' }]
      PlannedQuantity,

      @UI.identification: [{ position: 45, label: 'Birim' }]
      PlannedUom,

      @UI.lineItem:       [{ position: 50, label: 'Başlangıç Tarihi' }]
      @UI.identification: [{ position: 50, label: 'Önerilen Başlangıç' }]
      @UI.selectionField: [{ position: 30 }]
      SuggestedStartDate,

      @UI.lineItem:       [{ position: 60, label: 'Bitiş Tarihi' }]
      @UI.identification: [{ position: 60, label: 'Önerilen Bitiş' }]
      SuggestedEndDate,

      @UI.lineItem:       [{ position: 70, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 70, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.selectionField: [{ position: 40 }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,

      @UI.identification: [{ position: 75, label: 'Üretim Emri UUID' }]
      ProductionOrderUuid,

      @UI.identification: [{ position: 80, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Demand
}
