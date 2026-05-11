@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Item - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'BOM Kalemi',
  typeNamePlural: 'BOM Kalemleri',
  title: { type: #STANDARD, value: 'ItemNumber' },
  description: { type: #STANDARD, value: 'MaterialDescription' }
}
define view entity ZAUTO_C_BOMItem
  as projection on ZAUTO_R_BOMItem
{
  @UI.facet: [{
    id: 'BOMItemInfo',
    purpose: #STANDARD,
    type: #IDENTIFICATION_REFERENCE,
    label: 'BOM Kalemi Detayları',
    position: 10
  }]

  key ItemUuid,
      BomUuid,
      ParentItemUuid,
      MaterialUuid,

      @UI.lineItem:       [{ position: 10, label: 'Kalem No' }]
      @UI.identification: [{ position: 10, label: 'Kalem No' }]
      ItemNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme' }]
      @UI.identification: [{ position: 20, label: 'Malzeme' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @UI.lineItem:       [{ position: 25, label: 'Açıklama' }]
      @UI.identification: [{ position: 25, label: 'Açıklama' }]
      _Material.Description as MaterialDescription,

      @UI.lineItem:       [{ position: 30, label: 'Kalem Tipi' }]
      @UI.identification: [{ position: 30, label: 'Kalem Tipi' }]
      ItemCategory as ItemKind,

      @Semantics.quantity.unitOfMeasure: 'ComponentUom'
      @UI.lineItem:       [{ position: 40, label: 'Bileşen Miktarı' }]
      @UI.identification: [{ position: 40, label: 'Bileşen Miktarı' }]
      ComponentQuantity,

      @UI.lineItem:       [{ position: 45, label: 'Birim' }]
      @UI.identification: [{ position: 45, label: 'Birim' }]
      ComponentUom,

      @UI.lineItem:       [{ position: 50, label: 'Fire (%)' }]
      @UI.identification: [{ position: 50, label: 'Fire Oranı (%)' }]
      ScrapPercentage,

      @UI.lineItem:       [{ position: 60, label: 'Kritik' }]
      @UI.identification: [{ position: 60, label: 'Kritik Parça' }]
      IsCritical,

      @UI.lineItem:       [{ position: 70, label: 'Aktif' }]
      @UI.identification: [{ position: 70, label: 'Aktif' }]
      IsActive,

      @UI.identification: [{ position: 80, label: 'Açıklama' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _BOMHeader : redirected to parent ZAUTO_C_BOMHeader,
      _Material
}
