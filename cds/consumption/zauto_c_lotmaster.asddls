@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lot Master - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'Lot',
  typeNamePlural: 'Lotlar',
  title: { type: #STANDARD, value: 'LotNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define root view entity ZAUTO_C_LotMaster
  provider contract transactional_query
  as projection on ZAUTO_R_LotMaster
{
      @UI.facet: [
        { id: 'LotInfo', purpose: #STANDARD,
          type: #IDENTIFICATION_REFERENCE,
          label: 'Lot Detayları', position: 10 },
        { id: 'LotMovements', purpose: #STANDARD,
          type: #LINEITEM_REFERENCE,
          label: 'Lot Hareketleri', position: 20,
          targetElement: '_Movement' }
      ]

  key LotUuid,
      MaterialUuid,
      OrderUuid,
      PlanUuid,

      @UI.lineItem:       [{ position: 10, label: 'Lot No' }]
      @UI.identification: [{ position: 10, label: 'Lot No' }]
      @UI.selectionField: [{ position: 10 }]
      LotNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @UI.identification: [{ position: 25, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @Semantics.quantity.unitOfMeasure: 'LotUom'
      @UI.lineItem:       [{ position: 30, label: 'Miktar' }]
      @UI.identification: [{ position: 30, label: 'Lot Miktarı' }]
      Quantity,

      @UI.identification: [{ position: 35, label: 'Birim' }]
      LotUom,

      @UI.lineItem:       [{ position: 40, label: 'Üretim Tarihi' }]
      @UI.identification: [{ position: 40, label: 'Üretim Tarihi' }]
      @UI.selectionField: [{ position: 30 }]
      ProductionDate,

      @UI.lineItem:       [{ position: 50, label: 'Son Kullanma Tarihi' }]
      @UI.identification: [{ position: 50, label: 'Son Kullanma Tarihi' }]
      ExpiryDate,

      @UI.lineItem:       [{ position: 60, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 60, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.selectionField: [{ position: 40 }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,
      

      @UI.identification: [{ position: 70, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Material,
      _Plan,
      _Movement : redirected to composition child ZAUTO_C_LotMovement
      
}
