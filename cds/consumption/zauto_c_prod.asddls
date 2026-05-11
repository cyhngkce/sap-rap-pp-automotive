@UI.createHidden: false
@UI.updateHidden: false
@UI.deleteHidden: false
@EndUserText.label: 'Product Plan - Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'Üretim Planı',
  typeNamePlural: 'Üretim Planları',
  title: { type: #STANDARD, value: 'PlanNumber' },
  description: { type: #STANDARD, value: 'PlanTitle' }
}


define root view entity ZAUTO_C_Prod
  provider contract transactional_query
  as projection on ZAUTO_R_PROD
{
      @UI.facet: [
        { id: 'PlanInfo', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
          label: 'Plan Detayları', position: 10 },
        { id: 'Orders', purpose: #STANDARD, type: #LINEITEM_REFERENCE,
          label: 'Üretim Emirleri', position: 20,
          targetElement: '_ProductionOrder' },
          { id: 'Reservations',
              purpose: #STANDARD,
              type: #LINEITEM_REFERENCE,
              label: 'Malzeme Rezervasyonları',
              position: 30,
              targetElement: '_Reservation' },
          { id: 'CostEstimate',
          purpose: #STANDARD,
          type: #LINEITEM_REFERENCE,
          label: 'Maliyet Tahmini',
          position: 40,
          targetElement: '_CostEstimate' }
      ]

  key PlanUuid,

      @UI.lineItem: [{ position: 10, label: 'Plan No' },
                     { type: #FOR_ACTION, dataAction: 'submitForApproval',
                       label: 'Onaya Gönder', position: 10 },
                     { type: #FOR_ACTION, dataAction: 'approve',
                       label: 'Onayla', position: 20 },
                     { type: #FOR_ACTION, dataAction: 'reject',
                       label: 'Reddet', position: 30 },
                     { type: #FOR_ACTION, dataAction: 'startProduction',
                       label: 'Üretime Al', position: 40 },
                     { type: #FOR_ACTION, dataAction: 'completeProduction',
                       label: 'Üretimi Tamamla', position: 50 },
                     { type: #FOR_ACTION, dataAction: 'cancelPlan',
                       label: 'Planı İptal Et', position: 60 }]
      @UI.identification: [{ position: 10, label: 'Plan No' },
                            { type: #FOR_ACTION, dataAction: 'submitForApproval',
                              label: 'Onaya Gönder' },
                            { type: #FOR_ACTION, dataAction: 'approve',
                              label: 'Onayla' },
                            { type: #FOR_ACTION, dataAction: 'reject',
                              label: 'Reddet' }, 
                            { type: #FOR_ACTION, dataAction: 'startProduction',
                              label: 'Üretime Al' },
                            { type: #FOR_ACTION, dataAction: 'completeProduction',
                              label: 'Üretimi Tamamla' },
                            { type: #FOR_ACTION, dataAction: 'cancelPlan',
                              label: 'Planı İptal Et' }]
      @UI.selectionField: [{ position: 10 }]
      PlanNumber,

      @UI.lineItem:       [{ position: 20, label: 'Plan Başlığı' }]
      @UI.identification: [{ position: 20, label: 'Plan Başlığı' }]
      PlanTitle,
      
      
      @UI.identification: [{ position: 25, label: 'Malzeme' }]
        @UI.lineItem:       [{ position: 35, label: 'Malzeme' }]
        @Consumption.valueHelpDefinition: [{
          entity: { name: 'ZAUTO_C_Material', element: 'MaterialUuid' },
          additionalBinding: [{ 
            localElement: 'MaterialCode', 
            element: 'MaterialCode',
            usage: #RESULT
          }]
        }]
        MaterialUuid,


      @UI.lineItem:       [{ position: 30, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 30, label: 'Malzeme Kodu' }]

      MaterialCode,

      @UI.lineItem:       [{ position: 50, label: 'Başlangıç Tarihi' }]
      @UI.identification: [{ position: 50, label: 'Başlangıç Tarihi' }]
      PlannedStartDate,

      @UI.lineItem:       [{ position: 60, label: 'Bitiş Tarihi' }]
      @UI.identification: [{ position: 60, label: 'Bitiş Tarihi' }]
      PlannedEndDate,

      @UI.lineItem:       [{ position: 70, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 70, label: 'Statü', criticality: 'StatusCriticality' }]
      @UI.selectionField: [{ position: 30 }]
      Status,

      @UI.hidden: true
      StatusCriticality,

      @UI.identification: [{ position: 80, label: 'Red Nedeni' }]
      RejectionReason,

      @UI.identification: [{ position: 90, label: 'Onaylayan' }]
      ApprovedBy,

      @UI.identification: [{ position: 100, label: 'Onay Tarihi' }]
      ApprovedAt,
      @UI.identification: [{ position: 150, label: 'Notlar' }]
      Notes,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,
      _CostEstimate    : redirected to composition child ZAUTO_C_CostEstimate,
      _Reservation : redirected to composition child ZAUTO_C_StockReservation,
      _ProductionOrder : redirected to composition child ZAUTO_C_Order,
      _Material        : redirected to ZAUTO_C_Material
}
