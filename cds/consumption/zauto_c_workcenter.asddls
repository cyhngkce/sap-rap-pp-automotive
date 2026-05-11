@EndUserText.label: 'Work Center - Consumption View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'İş Merkezi',
  typeNamePlural: 'İş Merkezleri',
  title: { type: #STANDARD, value: 'WorkcenterId' },
  description: { type: #STANDARD, value: 'WorkcenterName' }
}
define root view entity ZAUTO_C_WorkCenter
  provider contract transactional_query
  as projection on ZAUTO_R_WorkCenter
{
      @UI.facet: [{ id: 'WorkCenterInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'İş Merkezi Detayları', position: 10 }]

  key WorkcenterUuid,

      @UI.lineItem:       [{ position: 10, label: 'İş Merkezi Kodu' }]
      @UI.identification: [{ position: 10, label: 'İş Merkezi Kodu' }]
      @UI.selectionField: [{ position: 10 }]
      WorkcenterId,

      @UI.lineItem:       [{ position: 20, label: 'İş Merkezi Adı' }]
      @UI.identification: [{ position: 20, label: 'İş Merkezi Adı' }]
      WorkcenterName,

      @UI.lineItem:       [{ position: 30, label: 'Tesis' }]
      @UI.identification: [{ position: 30, label: 'Tesis' }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZAUTO_VH_Plant', element: 'PlantId' }
        }]
      Plant,

      @Semantics.quantity.unitOfMeasure: 'CapacityUom'
      @UI.lineItem:       [{ position: 40, label: 'Günlük Kapasite' }]
      @UI.identification: [{ position: 40, label: 'Günlük Kapasite' }]
      Capacity,

      @UI.identification: [{ position: 45, label: 'Kapasite Birimi' }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' }
        }]
      CapacityUom,

      @Semantics.amount.currencyCode: 'Currency'
      @UI.lineItem:       [{ position: 50, label: 'Saatlik Maliyet' }]
      @UI.identification: [{ position: 50, label: 'Saatlik Maliyet' }]
      CostPerHour,
      @Consumption.valueHelpDefinition: [{
      entity: { name: 'I_Currency', element: 'Currency' }
    }]
      Currency,

      @UI.identification: [{ position: 60, label: 'Geçerlilik Başlangıcı' }]
      ValidFrom,

      @UI.identification: [{ position: 70, label: 'Geçerlilik Bitişi' }]
      ValidTo,

      @UI.lineItem:       [{ position: 60, label: 'Aktif' }]
      @UI.identification: [{ position: 80, label: 'Aktif' }]
      IsActive,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Machine
}
