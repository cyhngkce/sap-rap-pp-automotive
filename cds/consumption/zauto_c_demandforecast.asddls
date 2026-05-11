@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demand Forecast - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'Talep Tahmini',
  typeNamePlural: 'Talep Tahminleri',
  title: { type: #STANDARD, value: 'DemandNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define root view entity ZAUTO_C_DemandForecast
  provider contract transactional_query
  as projection on ZAUTO_R_DemandForecast
{
      @UI.facet: [{ id: 'DemandInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Talep Detayları', position: 10 }]

  key DemandUuid,
      @UI.identification: [{ position: 25, label: 'Malzeme' }]
        @UI.lineItem:       [{ position: 35, label: 'Malzeme' }]
        @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZAUTO_C_Material', element: 'MaterialUuid' },
          additionalBinding: [{ 
            localElement: 'MaterialCode', 
            element: 'MaterialCode',
            usage: #RESULT
          },
          { 
            localElement: 'MaterialDescription', 
            element: 'Description',
            usage: #RESULT
          }
          ]
        }]
        MaterialUuid,
      MrpRunUuid,

      @UI.lineItem:       [{ position: 10, label: 'Talep No' }]
      @UI.identification: [{ position: 10, label: 'Talep No' }]
      @UI.selectionField: [{ position: 10 }]
      DemandNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.selectionField: [{ position: 20 }]
      MaterialCode,

      @UI.lineItem:       [{ position: 30, label: 'Malzeme Adı' }]
      @UI.identification: [{ position: 30, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @UI.identification: [{ position: 40, label: 'Tahmin Tarihi' }]
      ForecastDate,

      @UI.identification: [{ position: 50, label: 'Yıl' }]
      ForecastYear,

      @UI.identification: [{ position: 60, label: 'Ay' }]
      ForecastMonth,

      @Semantics.quantity.unitOfMeasure: 'DemandUom'
      @UI.lineItem:       [{ position: 40, label: 'Miktar' }]
      @UI.identification: [{ position: 70, label: 'Talep Miktarı' }]
      DemandQuantity,

     @Consumption.valueHelpDefinition: [{
       entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' }
     }]
     @UI.identification: [{ position: 75, label: 'Birim' }]
     DemandUom,

      @UI.lineItem:       [{ position: 50, label: 'Kaynak' }]
      @UI.identification: [{ position: 80, label: 'Talep Kaynağı' }]
      @UI.selectionField: [{ position: 30 }]
      DemandSource,

      @UI.lineItem:       [{ position: 60, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 90, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.selectionField: [{ position: 40 }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,

      @UI.identification: [{ position: 100, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt

}
