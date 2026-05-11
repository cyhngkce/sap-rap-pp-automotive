@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Master - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'Malzeme',
  typeNamePlural: 'Malzemeler',
  title: { type: #STANDARD, value: 'MaterialCode' },
  description: { type: #STANDARD, value: 'Description' }
}
define root view entity ZAUTO_C_Material
  provider contract transactional_query
  as projection on ZAUTO_R_Material
{
      @UI.facet: [{ id: 'MaterialInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Malzeme Detayları', position: 10 }]

  key MaterialUuid,

      @UI.lineItem:       [{ position: 10, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 10, label: 'Malzeme Kodu' }]
      @UI.selectionField: [{ position: 10 }]
      MaterialCode,

      @UI.lineItem:       [{ position: 20, label: 'Açıklama' }]
      @UI.identification: [{ position: 20, label: 'Açıklama' }]
      Description,

      @UI.lineItem:       [{ position: 30, label: 'Malzeme Tipi' }]
      @UI.identification: [{ position: 30, label: 'Malzeme Tipi' }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZAUTO_VH_MatType', element: 'MatType' }
        }]
      MatType,

      @UI.lineItem:       [{ position: 40, label: 'Birim' }]
      @UI.identification: [{ position: 40, label: 'Temel Birim' }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' }
        }]
      BaseUom,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.lineItem:       [{ position: 50, label: 'Birim Fiyat' }]
      @UI.identification: [{ position: 50, label: 'Birim Fiyat' }]
      UnitPrice,
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'I_Currency', element: 'Currency' }
        }]
      Currency,

      @UI.identification: [{ position: 60, label: 'Tedarik Süresi (Gün)' }]
      LeadTimeDays,

      @Semantics.quantity.unitOfMeasure: 'MinStockUom'
      @UI.identification: [{ position: 70, label: 'Min. Stok Seviyesi' }]
      MinStockLevel,

      @UI.identification: [{ position: 75, label: 'Min. Stok Birimi' }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' }
        }]
      MinStockUom,

      @UI.lineItem:       [{ position: 60, label: 'Aktif' }]
      @UI.identification: [{ position: 80, label: 'Aktif' }]
      IsActive,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt
}
