@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock Reservation - Consumption View'
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo: {
  typeName: 'Malzeme Rezervasyonu',
  typeNamePlural: 'Malzeme Rezervasyonları',
  title: { type: #STANDARD, value: 'ReservationNumber' },
  description: { type: #STANDARD, value: 'MaterialCode' }
}
define view entity ZAUTO_C_StockReservation
  as projection on ZAUTO_R_StockReservation
{
      @UI.facet: [{ id: 'ReservInfo', purpose: #STANDARD,
                    type: #IDENTIFICATION_REFERENCE,
                    label: 'Rezervasyon Detayları', position: 10 }]

  key ReservationUuid,
      PlanUuid,
      MaterialUuid,

      @UI.lineItem:       [{ position: 10, label: 'Rezervasyon No' }]
      @UI.identification: [{ position: 10, label: 'Rezervasyon No' }]
      ReservationNumber,

      @UI.lineItem:       [{ position: 20, label: 'Malzeme Kodu' }]
      @UI.identification: [{ position: 20, label: 'Malzeme Kodu' }]
      MaterialCode,

      @UI.lineItem:       [{ position: 30, label: 'Malzeme Adı' }]
      @UI.identification: [{ position: 30, label: 'Malzeme Adı' }]
      _Material.Description as MaterialDescription,

      @Semantics.quantity.unitOfMeasure: 'ReservedUom'
      @UI.lineItem:       [{ position: 40, label: 'Gerekli Miktar' }]
      @UI.identification: [{ position: 40, label: 'Gerekli Miktar' }]
      ReservedQuantity,

      @UI.identification: [{ position: 45, label: 'Birim' }]
      ReservedUom,

      @UI.lineItem:       [{ position: 50, label: 'Tarih' }]
      @UI.identification: [{ position: 50, label: 'Rezervasyon Tarihi' }]
      ReservationDate,

      @UI.lineItem:       [{ position: 60, label: 'Statü', criticality: 'StatusCriticality'  }]
      @UI.identification: [{ position: 60, label: 'Statü', criticality: 'StatusCriticality'  }]
      Status,
      
      @UI.hidden: true
      StatusCriticality,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      _Material,
      _Plan : redirected to parent ZAUTO_C_Prod
}
