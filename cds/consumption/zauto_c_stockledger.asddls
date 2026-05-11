@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock Ledger - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'Stok',
  typeNamePlural: 'Stoklar',
  title: { type: #STANDARD, value: 'MaterialCode' },
  description: { type: #STANDARD, value: 'StorageLocation' }
}
define root view entity ZAUTO_C_StockLedger
  provider contract transactional_query
  as projection on ZAUTO_R_StockLedger
{
      @UI.facet: [{ id: 'StockInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Stok Detayları', position: 10 }]

  key StockUuid,
      MaterialUuid,

      @UI.lineItem:       [{ position: 10, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 10, label: 'Malzeme Kodu' }]
      @UI.selectionField: [{ position: 10 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_Material', element: 'MaterialCode' } }]
      MaterialCode,

      @UI.identification: [{ position: 15, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @Semantics.quantity.unitOfMeasure: 'StockUom'
      @UI.lineItem:       [{ position: 20, label: 'Toplam Miktar' }]
      @UI.identification: [{ position: 20, label: 'Toplam Stok' }]
      TotalQuantity,

      @Semantics.quantity.unitOfMeasure: 'StockUom'
      @UI.lineItem:       [{ position: 30, label: 'Rezerve Miktar' }]
      @UI.identification: [{ position: 30, label: 'Rezerve Stok' }]
      ReservedQuantity,

      @Semantics.quantity.unitOfMeasure: 'StockUom'
      @UI.lineItem:       [{ position: 40, label: 'Serbest Miktar' }]
      @UI.identification: [{ position: 40, label: 'Serbest Stok' }]
      FreeQuantity,

      @UI.identification: [{ position: 45, label: 'Birim' }]
      StockUom,
      

      @UI.lineItem:       [{ position: 50, label: 'Son Hareket' }]
      @UI.identification: [{ position: 50, label: 'Son Hareket Tarihi' }]
      LastMovementDate,

      @UI.lineItem:       [{ position: 60, label: 'Depo' }]
      @UI.identification: [{ position: 60, label: 'Depolama Yeri' }]
      @UI.selectionField: [{ position: 20 }]
      StorageLocation,

      @UI.identification: [{ position: 70, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Material
}
