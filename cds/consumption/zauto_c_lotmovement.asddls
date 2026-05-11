@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lot Movement - Consumption View'
@Metadata.ignorePropagatedAnnotations: false

@UI: {
  headerInfo: {
    typeName:       'Hareket',
    typeNamePlural: 'Hareketler',
    title: { value: 'MovementNumber' }
  }
}

define view entity ZAUTO_C_LotMovement
  as projection on ZAUTO_R_LotMovement
{
      @UI.facet: [
        {
          id:       'GeneralInfo',
          purpose:  #STANDARD,
          type:     #IDENTIFICATION_REFERENCE,
          label:    'Hareket Bilgileri',
          position: 10
        }
      ]

      @UI.lineItem:      [{ position: 10, label: 'Hareket No' }]
      @UI.identification:[{ position: 10, label: 'Hareket No' }]
      key MovementUuid,

      @UI.lineItem:      [{ position: 20, label: 'Hareket No' }]
      @UI.identification:[{ position: 20, label: 'Hareket No' }]
      @UI.selectionField:[{ position: 10 }]
      MovementNumber,

      LotUuid,

      @UI.lineItem:      [{ position: 30, label: 'Malzeme' }]
      @UI.identification:[{ position: 30, label: 'Malzeme' }]
      @UI.selectionField:[{ position: 20 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZAUTO_C_Material', element: 'MaterialUuid' }
      }]
      @ObjectModel.text.element: ['MaterialCode']
      MaterialUuid,

      @UI.lineItem:      [{ position: 40, label: 'Malzeme Kodu' }]
      @UI.identification:[{ position: 40, label: 'Malzeme Kodu' }]
      MaterialCode,

      @UI.lineItem:      [{ position: 50, label: 'Tip', criticality: 'MovementTypeCriticality' }]
      @UI.identification:[{ position: 50, label: 'Tip', criticality: 'MovementTypeCriticality' }]
      @UI.selectionField:[{ position: 30 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZAUTO_R_LotMovement', element: 'MovementType' }
      }]
      MovementType,

      @UI.hidden: true
      MovementTypeCriticality,

      @UI.lineItem:      [{ position: 60, label: 'Tarih' }]
      @UI.identification:[{ position: 60, label: 'Tarih' }]
      MovementDate,

      @UI.lineItem:      [{ position: 70, label: 'Saat' }]
      @UI.identification:[{ position: 70, label: 'Saat' }]
      MovementTime,

      @UI.lineItem:      [{ position: 80, label: 'Miktar' }]
      @UI.identification:[{ position: 80, label: 'Miktar' }]
      MovementQuantity,

      @UI.identification:[{ position: 90, label: 'Birim' }]
      MovementUom,

      @UI.identification:[{ position: 100, label: 'Referans' }]
      ReferenceUuid,

      @UI.identification:[{ position: 110, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Lot      : redirected to parent ZAUTO_C_LotMaster,
      _Material : redirected to ZAUTO_C_Material
}
