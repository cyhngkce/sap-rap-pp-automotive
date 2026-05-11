# ZAUTO PP — Otomotiv Üretim Planlama Sistemi

> **SAP BTP ABAP Cloud Trial** üzerinde geliştirilmiş, otomotiv sektörü odaklı uçtan uca üretim planlama (Production Planning) sistemi.
---

## 📋 İçindekiler

- [Proje Hakkında](#-proje-hakkında)
- [Mimari](#-mimari)
- [İş Akışı](#-iş-akışı)
- [Teknik Özellikler](#-teknik-özellikler)
- [Servis Yapısı](#-servis-yapısı)
- [Master Data](#-master-data)
- [Trial Ortamı Kararları](#-trial-ortamı-kararları)
- [Kurulum](#-kurulum)
- [Test](#-test)
- [Bilinen Sınırlamalar](#-bilinen-sınırlamalar)
- [Yol Haritası](#-yol-haritası)
- [İletişim](#-iletişim)

---

## 🎯 Proje Hakkında

ZAUTO PP, bir otomotiv üreticisinin **talep tahmininden lot bazlı üretim takibine** kadar tüm üretim planlama sürecini yöneten bir sistemdir. SAP'nin standart PP (Production Planning) modülünün **RAP managed BO tabanlı** bir simülasyonudur.

### Çözdüğü problem

Otomotiv parçaları (motor, piston, krank mili, subap seti vb.) üretiminde:
- **Tahmin**: Aylık talep tahmini girişi
- **MRP**: Net ihtiyaç hesabı, planlanmış sipariş üretimi
- **Planlama**: Üretim planı oluşturma, BOM patlatma, kapasite hesaplama
- **Onay süreci**: Stok kontrolü ile onay/red akışı
- **Üretim**: Lot oluşturma, stok hareketi, gerçekleşme takibi
- **Maliyet**: Tahmin, gerçekleşen, sapma hesabı

### Hedef kitle

- **Üretim planlamacısı**: Plan oluşturma, MRP çalıştırma, onay
- **Üretim sorumlusu**: Üretim başlatma, lot takibi
- **Maliyet analisti**: Maliyet sapma raporu

---

## 🏗 Mimari

### Katman yapısı

```
┌─────────────────────────────────────────────────────────┐
│  Fiori Elements (List Report + Object Page)             │
│  - 5 ayrı uygulama (PP, BOM, Lot, Cost, Master Data)    │
└─────────────────────────────────────────────────────────┘
                          ↑
                    OData V4 (UI binding)
                          ↑
┌─────────────────────────────────────────────────────────┐
│  Service Bindings (5 adet)                              │
│  - ZAUTO_PP_SB / ZAUTO_BOM_SB / ZAUTO_LOT_SB            │
│  - ZAUTO_COST_SB / ZAUTO_MD_SB                          │
└─────────────────────────────────────────────────────────┘
                          ↑
┌─────────────────────────────────────────────────────────┐
│  Service Definitions + Projection BDEFs (strict 2)      │
└─────────────────────────────────────────────────────────┘
                          ↑
┌─────────────────────────────────────────────────────────┐
│  Behavior Implementations (RAP Managed BO)              │
│  - lhc_ProductPlan / lhc_PlannedOrder / lhc_LotMaster   │
│  - 8 action, 10 determination, 6 validation             │
└─────────────────────────────────────────────────────────┘
                          ↑
┌─────────────────────────────────────────────────────────┐
│  CDS Interface Views (Root + Child) — strict(2)         │
└─────────────────────────────────────────────────────────┘
                          ↑
┌─────────────────────────────────────────────────────────┐
│  DDIC Tables (zauto_pp_*) + Draft tables (*_d)          │
└─────────────────────────────────────────────────────────┘
                          ↑
┌─────────────────────────────────────────────────────────┐
│  Helper Layer                                           │
│  - zcl_zauto_pp_helper (number gen, T100, format)       │
│  - zif_zauto_pp_const (sabitler)                        │
│  - ZMC_ZAUTO_PP (51 T100 mesajı)                        │
└─────────────────────────────────────────────────────────┘
```

### BO Hiyerarşisi

Sistem **3 ana composition tree** üzerine kuruludur:

```
ProductPlan (Root)
├── ProductionOrder
│   └── Operation
├── StockReservation
└── CostEstimate

LotMaster (Root)
└── LotMovement

BOMHeader (Root)
└── BOMItem
```

Standalone entity'ler:
- **PlannedOrder** — MRP çıktısı
- **DemandForecast** — Aylık talep
- **StockLedger** — Mamul ve hammadde stok kaydı

Master Data:
- **Material**, **WorkCenter**, **Machine**, **Shift**

---

## 🔄 İş Akışı

### Tam üretim akışı

```
┌──────────────┐     ┌──────────┐     ┌────────────────┐
│   Demand     │────▶│   MRP    │────▶│ Planned Order  │
│   Forecast   │     │ (action) │     │   (OPEN)       │
│  (OPEN)      │     │          │     │                │
└──────────────┘     └──────────┘     └────────┬───────┘
                                               │ convertToOrder
                                               ▼
┌──────────────────────────────────────────────────────┐
│  ProductPlan (NEW)                                   │
│  ├── ProductionOrder (NEW)                           │
│  │   └── Operation (NEW)                             │
│  ├── StockReservation (PENDING)                      │
│  └── CostEstimate (DRAFT)                            │
└────────────────────────┬─────────────────────────────┘
                         │ submitForApproval
                         ▼
                   ┌───────────┐
                   │ IN_REVIEW │
                   └─────┬─────┘
                         │
            ┌────────────┴────────────┐
            ▼                         ▼
      ┌──────────┐              ┌─────────┐
      │ approve  │              │ reject  │
      │ (stok    │              │ (sebep  │
      │  kontrol)│              │ zorunlu)│
      └────┬─────┘              └────┬────┘
           ▼                         ▼
    ┌─────────────┐            ┌─────────┐
    │  APPROVED   │            │ REJECTED│──┐
    │ Reservation │            └─────────┘  │ submitForApproval
    │  RESERVED   │                         │
    │  Stok       │                         ▼
    │  azaldı     │                    (IN_REVIEW)
    └──────┬──────┘
           │ startProduction
           ▼
   ┌──────────────────┐
   │  IN_PRODUCTION   │
   │  - Lot oluşur    │
   │  - PRODUCED      │
   │    hareket       │
   │  - Stok tüketim  │
   │  - Mamul stoğu   │
   │    artar         │
   │  - Reservation   │
   │    CONSUMED      │
   └────────┬─────────┘
            │ completeProduction (popup: saat + gen.gider)
            ▼
      ┌───────────┐                    ┌──────────┐
      │ COMPLETED │                    │ CANCELLED│
      │ Cost      │                    │ Reservatn│
      │ ACTUAL    │                    │ RELEASED │
      │ Variance  │                    │ Stok geri│
      └───────────┘                    └──────────┘
       (terminal)                       (terminal)
```

### Status Criticality

9 entity'de status renkli badge ile gösterilir:

| Status | Renk | Anlam |
|--------|------|-------|
| NEW | ⚪ Gri (0) | Yeni oluşturuldu |
| IN_REVIEW | 🟡 Sarı (2) | Onay bekliyor |
| APPROVED | 🔵 Mavi (5) | Onaylandı |
| IN_PRODUCTION | 🟢 Yeşil (3) | Üretimde |
| COMPLETED | 🟢 Yeşil (3) | Tamamlandı |
| REJECTED | 🔴 Kırmızı (1) | Reddedildi |
| CANCELLED | 🔴 Kırmızı (1) | İptal edildi |

### Progress Bar

- **Order — CompletionRate**: `#MAXIMIZE` direction (0% kırmızı → 100% yeşil)
- **Operation — CapacityPercentage**: `#MINIMIZE` direction (%60 altı yeşil → %80 üstü kırmızı, darboğaz uyarısı)

---

## 🛠 Teknik Özellikler

### RAP Tasarım

- **`strict(2)`** TÜM 20 BDEF'te — ABAP Cloud'un en sıkı uyumluluk seviyesi
- **`with draft`** her root BO'da — draft enabled, optimistic concurrency
- **`with cross associations`** modern syntax kullanan BDEF'lerde
- **Composition pattern**:
  - `ProductPlan ↔ ProductionOrder ↔ Operation`
  - `ProductPlan ↔ StockReservation`
  - `ProductPlan ↔ CostEstimate`
  - `LotMaster ↔ LotMovement`
  - `BOMHeader ↔ BOMItem`
- **Lock cascade**: child'lar parent'ın lock'unu otomatik miras alır (`lock dependent by _Plan`)
- **Authorization cascade**: child'lar parent'ın yetkisini miras alır (`authorization dependent by _Plan`)
- **`%cid` UUID-tabanlı**: `CID_RSV_<uuid>`, `CID_LOT_<uuid>` — composition CREATE'de parent-child binding

### Action'lar (8 toplam)

| BO | Action | Tip | Açıklama |
|----|--------|-----|----------|
| ProductPlan | submitForApproval | Status değişimi | NEW/REJECTED → IN_REVIEW |
| ProductPlan | approve | Stok kontrol + reservation lock | Toplu MODIFY, stok delta agregasyonu |
| ProductPlan | reject | Sebep zorunlu, parameter ile | RejectionReason field zorunlu |
| ProductPlan | startProduction | Lot oluşturma + stok tüketim | Component consume + finished stock update |
| ProductPlan | completeProduction | **Popup parameter** | Saat + genel gider → ActualCost + Variance hesabı |
| ProductPlan | cancelPlan | Reverse action | Reservation RELEASED + stok geri ekle |
| PlannedOrder | runMRP | Static factory action | Cross-BO: PlannedOrder + DemandForecast |
| PlannedOrder | convertToOrder | BOM patlama + plan oluşturma | Multi-entity composition CREATE |

### Side Effects

Tüm action'lar için side effects tanımlandı. Kullanıcı F5'e basmadan:
- Status değişimleri anlık yansır
- Composition child entity'ler (Order, Reservation, Cost) otomatik refresh
- Butonlar (Onayla, Reddet, vs.) iş kuralına göre **enable/disable** otomatik güncellenir

### Determination'lar (10 toplam)

Numara üretimi otomasyonu:
- `setDemandNumber`, `setPlannedOrderNumber`, `generatePlanNumber`, `generateOrderNumber`, `generateOperationNumber`, `generateBomNumber`, `generateCostNumber`, `generateLotNumber`, `generateMovementNumber`, `generateReservationNumber`

Tüm numara üretimi merkezi `zcl_zauto_pp_helper=>generate_business_number` üzerinden. Format: `{PREFIX}{HHMMSS}{NN}` — örn. `PP14305501`, `ORD18203401`.

### Validation'lar (6 toplam)

- `validateDemandQuantity` — quantity > 0
- `validateMandatoryFields` — plan başlığı, malzeme, tarih aralığı zorunlu
- `validateStatusTransition` — state machine kuralları
- `validateQuantity` — order miktar > 0 (PlannedOrder)
- `validateBOMCompleteness` — BOM kalemi var mı kontrolü
- `validateCostData` — plan ve para birimi zorunlu

### Action with Parameter (Popup)

`completeProduction` action'ı **structure parametresi** alır:

```abap
action ( features : instance ) completeProduction parameter zauto_s_complete_param;
```

Structure içeriği:
- `actual_labor_hours` — Gerçekleşen işçilik süresi (saat)
- `extra_overhead_cost` — Ekstra genel gider

Fiori Elements bunu **otomatik popup** olarak render eder. Kullanıcı değerleri girdiğinde:

```
ActualCost = MaterialCost + (actual_labor_hours × WorkCenter.cost_per_hour) + extra_overhead_cost
Variance = ActualCost - TotalCost (planned)
VariancePercentage = (Variance / TotalCost) × 100
```

### Performans

- **Pre-fetch pattern**: `convertToOrder` ve `approve` action'larında master data tek seferde çekilir, loop içi SELECT yok
- **Stock map injection**: `update_finished_stock` parametre olarak `it_stock_map` alır — loop içinde SELECT SINGLE yok
- **Accumulator pattern**: `approve` ve `reject` action'larında internal table biriktirme + tek toplu MODIFY (plan sayısından bağımsız sabit MODIFY sayısı)
- **Stok delta agregasyonu**: Aynı malzeme birden fazla plan'da rezerve edildiğinde toplu hesap (race condition önlendi)
- **`SORTED TABLE WITH KEY`**: Hash arama için kullanıldı

### Kod Kalitesi

- **Magic string yok** — tüm sabitler `zif_zauto_pp_const` interface'inde
- **Mesajlar T100 üzerinden** (`ZMC_ZAUTO_PP`) — **51 mesaj**, dile bağımsız, i18n hazır
- **`cl_abap_context_info`** kullanıldı — released API, `sy-uname`/`sy-mandt` yasak ihlali yok
- **`%control-XXX` field maskeleri** — RAP framework'e doğru sinyal
- **ABAP Doc yorumları** — public method'larda mevcut

---

## 🌐 Servis Yapısı

5 ayrı OData V4 servisi:

| Servis | Açıklama | Ana Entity'ler |
|--------|----------|----------------|
| **ZAUTO_PP_SB** | Ana üretim akışı | ProductPlan, ProductionOrder, Operation, PlannedOrder, DemandForecast, StockReservation, CostEstimate |
| **ZAUTO_MD_SB** | Master data | Material, WorkCenter, Machine, Shift |
| **ZAUTO_BOM_SB** | BOM yönetimi | BOMHeader, BOMItem |
| **ZAUTO_LOT_SB** | Lot takibi | LotMaster, LotMovement |
| **ZAUTO_COST_SB** | Stok | StockLedger |

Servis ayrımı **kullanıcı rolüne göre** yapıldı: planlamacı PP servisi kullanır, satın almacı master data servisi kullanır vb.

---

## 📦 Master Data

### Material

Malzeme master verisi. 4 tip:

| Tip | Açıklama |
|-----|----------|
| **FINISHED** | Mamul (satışa hazır) |
| **SEMI** | Yarı mamul (montaj öncesi) |
| **PURCHASED** | Satın alınan parça |
| **RAW** | Hammadde |

Her malzemenin **lead time**, **min stok seviyesi**, **birim fiyat**, **base UoM** bilgisi tutulur.

### WorkCenter (İş Merkezi)

Üretim operasyonlarının yapıldığı mantıksal lokasyonlar. Her work center için:
- **Günlük kapasite** (saat)
- **Saatlik maliyet** (`cost_per_hour`) → işçilik hesabında kullanılır
- **Tesis bilgisi**
- **Aktif/Pasif durumu**

İşçilik maliyeti hesabı:
```
ActualLaborCost = ActualHours × WorkCenter.cost_per_hour
```

### Machine (Makine)

İş merkezlerine atanmış fiziksel üretim ekipmanları:
- **Setup süresi** (kalıp/araç değişim zamanı)
- **Maksimum kapasite**
- **Durum**: ACTIVE / MAINTENANCE / BROKEN

### Shift (Vardiya)

Çalışma takvimi tanımları:
- **Başlangıç/bitiş saati**
- **Toplam çalışma süresi**
- **Çalışılan günler** (bit pattern: `1111100` = Pazartesi-Cuma)

---

## ⚙ Trial Ortamı Kararları

ABAP Cloud Trial'ın kısıtları nedeniyle bilinçli tasarım kararları alındı:

### 1. Hardcode Routing Konfigürasyonu

Gerçek SAP'nin routing tabloları (`PLPO`, `PLAS`) Trial'da yok. `get_routing_config` metodu malzeme tipine göre **hardcode** süre/kapasite döndürür:
- `FINISHED` → 2.50 saat/birim, montaj
- `SEMI` → 1.00 saat/birim, işleme
- `PURCHASED` → 0.50 saat/birim, işleme
- `RAW` → 0.25 saat/birim

**Production migration:** Bu konfigürasyon `PLPO`-benzeri custom tabloya alınır, kullanıcı yönetir.

### 2. Authorization Pattern Hazır

Trial'da custom auth object oluşturma kısıtlı. `get_global_authorizations` metotları **strict(2) compliant pattern**'da yazılı:

```abap
IF requested_authorizations-%create = if_abap_behv=>mk-on.
  result-%create = if_abap_behv=>auth-allowed.  " production'da role check
ENDIF.
```

**Production migration:** PFCG role check, `S_RFC` veya custom auth object ile değiştirilir.

### 3. Numara Üretimi Custom Algoritma

SAP standart `cl_numberrange_runtime` Trial'da kısıtlı. `zcl_zauto_pp_helper=>generate_business_number` **`HHMMSS{NN}` formatında** çalışır:
- Aynı saniyede max 99 numara
- Çakışma riski pratikte sıfır

**Production migration:** Number range objesi (NRIV) kullanılır.

### 4. Multi-Level BOM Yok

`explode_bom_for_order` **tek seviye** patlatır.

**Production migration:** Recursive explosion eklenir (3-7 seviye otomotiv BOM'u tipik).

---

## 📦 Kurulum

### Önkoşullar

- SAP BTP ABAP Cloud Trial (free tier yeterli)
- ADT (ABAP Development Tools) — Eclipse 2024-03 veya üzeri
- Trial servis kullanıcısı

### Adımlar

1. **Repository import**
   ```
   ADT → File → Import → ABAP Repository Object Import
   → Zip dosyasını seç (zauto_pp.zip)
   ```

2. **Aktivasyon**
   ```
   Paket → Sağ tık → Activate inactive ABAP development objects
   ```

3. **Test verisi yükleme** (opsiyonel)
   ```abap
   zcl_zauto_pp_testdata → F9 (Run as ABAP Application)
   ```

4. **Service binding publish**
   - Her service binding → "Publish Local Service Endpoint"

5. **Fiori Preview**
   - `ZAUTO_PP_SB` aç → `ProductPlan` seç → Preview

---

## 🧪 Test

### Unit Test'ler

ADT'de test sınıflarını çalıştırma:

```
zcl_zauto_pp_helper       → Sağ tık → Run As → ABAP Unit Test (Ctrl+Shift+F10)
zbp_auto_r_prod           → Sağ tık → Run As → ABAP Unit Test
```

**Test envanteri (22 toplam):**

| Test Sınıfı | Test Sayısı | Tip |
|-------------|-------------|-----|
| `ltc_helper_business_number` | 5 | Pure unit (number generation) |
| `ltc_helper_format_message` | 5 | Pure unit (placeholder replace) |
| `ltc_helper_t100_message` | 3 | Pure unit (T100 message struct) |
| `ltc_approve_action` | 3 | BO handler with CDS Test Double |
| `ltc_start_production` | 3 | BO handler (negative scenarios) |
| `ltc_cancel_plan` | 3 | BO handler (state machine rules) |

Tüm testler **DURATION SHORT** ve **RISK LEVEL HARMLESS**.

### CDS Test Double Framework

BO handler testleri **`cl_cds_test_environment`** ile DB izolasyonu sağlar:
- Test öncesi mock environment kurulur
- `insert_test_data` ile fixture yüklenir
- Test sonrası `clear_doubles` ile temizlik

---

## ⚠ Bilinen Sınırlamalar

### Fonksiyonel

- Multi-level BOM patlatma yok (tek seviye)
- Capacity leveling yok (paralel order'lar çakışabilir)
- Routing configuration hardcode (custom config tablosu yok)
- Tek operasyon per order (çoklu işlem zinciri yok)

### Teknik

- DCL access control (CDS view'larında `#NOT_REQUIRED`)
- Custom authorization object (Trial kısıtı)
- Number range object (NRIV — Trial kısıtı)

### Master Data

- `'PC'` UoM tanımlı değil (T006 eksik) — `'EA'` kullanıldı
- Currency'ler sadece `TRY` test edildi

---

## 🗺 Yol Haritası

### v1.1 (Yakın)
- [ ] DCL örneği — Material için satır seviyesi yetkilendirme
- [ ] convertToOrder + runMRP için integration test
- [ ] consume_components batch optimization
- [ ] UI Adaptation Manager ile filter management

### v1.2 (Orta vade)
- [ ] Multi-level BOM (recursive explosion)
- [ ] Cost variance detaylı kategorileri
- [ ] Custom virtual element calculator class
- [ ] Capacity leveling

### v2.0 (Uzun vade)
- [ ] BTP Workflow Service entegrasyonu
- [ ] BTP Event Mesh entegrasyonu
- [ ] Job Scheduling (nightly MRP run)
- [ ] Overview Page (KPI dashboard)
- [ ] Analytical List Page (cost variance raporu)

---

## 📊 Proje İstatistikleri

- **37** DDIC tablosu (active + draft)
- **36** CDS view (interface + consumption + value help)
- **20** BDEF (10 root + 10 projection) — **hepsi strict(2)**
- **5** OData V4 servisi
- **51** T100 mesajı
- **8** action
- **10** determination
- **6** validation
- **22** ABAP Unit testi
- **9** entity'de status criticality
- **2** progress bar criticality

---

## 🎓 Kullanılan SAP Pattern'leri

1. **RAP Managed BO with Draft** — Tüm CRUD ve action'lar
2. **Composition vs Association** — ProductPlan composition tree
3. **Cross-BO operations** — runMRP PlannedOrder + DemandForecast cross-BO update
4. **Failure handling pattern** — `MAPPED/FAILED/REPORTED` ile rollback
5. **`%cid` UUID referansı** — Composition CREATE'de parent-child binding
6. **State machine validation** — Önceden tanımlı geçiş matrisi
7. **Pre-fetch + Accumulator pattern** — N+1 önleme
8. **Stock delta aggregation** — Race condition önleme
9. **Fiori Elements annotation** — `@UI.lineItem`, `@UI.identification`, `@UI.facet`, `@UI.dataPoint`
10. **Status criticality** — Renkli badge ile UX
11. **Progress bar** — `@UI.dataPoint` + `criticalityCalculation`
12. **Action enable/disable** — `get_instance_features` ile durum bazlı buton kontrolü
13. **Side effects** — Action sonrası UI partial refresh
14. **Action with parameter** — Popup ile kullanıcı input alma
15. **CDS Test Double Framework** — DB izolasyonlu test
16. **T100 message integration** — `new_message(id, number, severity, v1...)` pattern
17. **strict(2) compliance** — `requested_authorizations` kontrolü, composition kuralları
