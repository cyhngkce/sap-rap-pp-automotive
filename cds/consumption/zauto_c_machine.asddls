@EndUserText.label: 'Machine - Consumption View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'Makine',
  typeNamePlural: 'Makineler',
  title: { type: #STANDARD, value: 'MachineId' },
  description: { type: #STANDARD, value: 'MachineName' }
}
define root view entity ZAUTO_C_Machine
  provider contract transactional_query
  as projection on ZAUTO_R_Machine
{
      @UI.facet: [{ id: 'MachineInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Makine Detayları', position: 10 }]

  key MachineUuid,
      

      @UI.lineItem:       [{ position: 10, label: 'Makine Kodu' }]
      @UI.identification: [{ position: 10, label: 'Makine Kodu' }]
      @UI.selectionField: [{ position: 10 }]
      MachineId,

      @UI.lineItem:       [{ position: 20, label: 'Makine Adı' }]
      @UI.identification: [{ position: 20, label: 'Makine Adı' }]
      MachineName,

      @UI.identification: [{ position: 25, label: 'İş Merkezi' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_WorkCenter', element: 'WorkcenterUuid' } }]
      WorkcenterUuid,

      @Semantics.quantity.unitOfMeasure: 'CapacityUom'
      @UI.lineItem:       [{ position: 30, label: 'Maks. Kapasite' }]
      @UI.identification: [{ position: 30, label: 'Maks. Kapasite' }]
      MaxCapacity,

      @UI.identification: [{ position: 35, label: 'Kapasite Birimi' }]
      @Consumption.valueHelpDefinition: [{
      entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' }
    }]
      CapacityUom,

      @UI.identification: [{ position: 40, label: 'Kurulum Süresi' }]
      SetupTime,

      @UI.identification: [{ position: 45, label: 'Kurulum Birimi' }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'I_UnitOfMeasure', element: 'UnitOfMeasure' }
        }]
      SetupTimeUom,

      @UI.lineItem:       [{ position: 40, label: 'Statü' }]
      @UI.identification: [{ position: 50, label: 'Statü' }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZAUTO_VH_MachineStatus', element: 'Status' }
        }]
      Status,

      @UI.lineItem:       [{ position: 50, label: 'Aktif' }]
      @UI.identification: [{ position: 60, label: 'Aktif' }]
      IsActive,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _WorkCenter
}
