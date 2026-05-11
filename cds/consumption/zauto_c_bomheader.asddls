@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Header - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'BOM (Malzeme Listesi)',
  typeNamePlural: 'BOM (Malzeme Listeleri)',
  title: { type: #STANDARD, value: 'BomNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define root view entity ZAUTO_C_BOMHeader
  provider contract transactional_query
  as projection on ZAUTO_R_BOMHeader
{
      @UI.facet: [
        { id: 'BOMInfo', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
          label: 'Malzeme Listesi Detayları', position: 10 },
        { id: 'BOMItems', purpose: #STANDARD, type: #LINEITEM_REFERENCE,
          label: 'Malzeme Listesi Kalemleri', position: 20,
          targetElement: '_BOMItem' }
      ]

  key BomUuid,
      MaterialUuid,

      @UI.selectionField: [{ position: 10 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_R_BOMHEADER', element: 'BomNumber' } }]
      BomNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @UI.identification: [{ position: 25, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @UI.lineItem:       [{ position: 30, label: 'Geçerlilik Başlangıcı' }]
      @UI.identification: [{ position: 30, label: 'Geçerlilik Başlangıcı' }]
      ValidFrom,

      @UI.lineItem:       [{ position: 40, label: 'Geçerlilik Bitişi' }]
      @UI.identification: [{ position: 40, label: 'Geçerlilik Bitişi' }]
      ValidTo,

      @Semantics.quantity.unitOfMeasure: 'BaseUom'
      @UI.identification: [{ position: 50, label: 'Temel Miktar' }]
      BaseQuantity,

      @UI.identification: [{ position: 55, label: 'Temel Birim' }]
      BaseUom,

      @UI.lineItem:       [{ position: 50, label: 'Statü' }]
      @UI.identification: [{ position: 60, label: 'Statü' }]
      @UI.selectionField: [{ position: 30 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_R_BOMHEADER', element: 'Status' } }]
      Status,

      @UI.identification: [{ position: 70, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _BOMItem : redirected to composition child ZAUTO_C_BOMItem,
      _Material
}
