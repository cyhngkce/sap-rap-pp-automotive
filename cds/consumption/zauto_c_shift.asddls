@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Shift - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.createHidden: false
@UI.deleteHidden: false
@UI.headerInfo: {
  typeName: 'Vardiya',
  typeNamePlural: 'Vardiyalar',
  title: { type: #STANDARD, value: 'ShiftId' },
  description: { type: #STANDARD, value: 'ShiftName' }
}
define root view entity ZAUTO_C_Shift
  provider contract transactional_query
  as projection on ZAUTO_R_Shift
{
      @UI.facet: [{ id: 'ShiftInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Vardiya Detayları', position: 10 }]

  key ShiftUuid,

      @UI.lineItem:       [{ position: 10, label: 'Vardiya Kodu' }]
      @UI.identification: [{ position: 10, label: 'Vardiya Kodu' }]
      @UI.selectionField: [{ position: 10 }]
      ShiftId,

      @UI.lineItem:       [{ position: 20, label: 'Vardiya Adı' }]
      @UI.identification: [{ position: 20, label: 'Vardiya Adı' }]
      ShiftName,

      @UI.identification: [{ position: 25, label: 'İş Merkezi' }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZAUTO_C_WorkCenter', element: 'WorkcenterUuid' } }]
      WorkcenterUuid,

      @UI.lineItem:       [{ position: 30, label: 'Başlangıç Saati' }]
      @UI.identification: [{ position: 30, label: 'Başlangıç Saati' }]
      StartTime,

      @UI.lineItem:       [{ position: 40, label: 'Bitiş Saati' }]
      @UI.identification: [{ position: 40, label: 'Bitiş Saati' }]
      EndTime,

      @UI.lineItem:       [{ position: 50, label: 'Çalışma Saati' }]
      @UI.identification: [{ position: 50, label: 'Çalışma Saati' }]
      WorkingHours,

      @UI.lineItem:       [{ position: 60, label: 'Çalışma Günleri' }]
      @UI.identification: [{ position: 60, label: 'Çalışma Günleri' }]
      @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZAUTO_VH_ShiftDays', element: 'ValidDays' }
        }]
      ValidDays,

      @UI.lineItem:       [{ position: 70, label: 'Aktif' }]
      @UI.identification: [{ position: 70, label: 'Aktif' }]
      IsActive,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _WorkCenter
}
