import JapanTaxLaw.TaxFinance

/-
# TouristTaxTaxablePassengers — 国際観光旅客税法施行規則 art.3(2) ホ（課税旅客数）

Pinned source (independent re-extraction from the scoped article):
  Law id: 430M60000040039 (国際観光旅客税法施行規則)
  Raw snapshot: data/raw/430M60000040039_20250401_507M60000040024.law.json
  Article: 第三条 (計算書の記載事項), 第二号 イ〜ホ

原文逐語（一字一句改変なし）:
  「イ　旅客の数
    ロ　国際観光旅客等でない者の数
    ハ　法第六条各号に掲げる者の数
    ニ　他の法律の規定により本邦からの出国につき国際観光旅客税を免除される者の数
    ホ　イに掲げる数からロからニまでに掲げる数の合計数を控除した数」

Variable contract (typed, unit recorded, domain Nat):
  `i  : Nat` = イ 旅客の数 (人).
  `ro : Nat` = ロ 国際観光旅客等でない者の数 (人).
  `ha : Nat` = ハ 法第六条各号に掲げる者の数 (人).
  `ni : Nat` = ニ 他の法律による免税者の数 (人).
  `taxablePassengers i ro ha ni = i - (ro + ha + ni)` as a signed integer
  difference. A valid passenger count additionally requires
  `ro + ha + ni ≤ i`; the source clause does not specify a zero-floor rule.
  Unit: 人; the four source counts are caller-supplied naturals.

Scope: ONLY the arithmetic definition of ホ. The identification of the four
counts from source documents, the ヘ tax amount, and all other articles are
NOT MODELLED. No `sorry`, `admit`, `axiom` or finite enumeration.
-/

namespace JapanTaxLaw.TouristTaxTaxablePassengers

/-- ホの明示された差を符号付きで保持する。適法な旅客数とするには
    控除数の合計が旅客総数以下であることを別途示す必要がある。 -/
def taxablePassengers (i ro ha ni : Nat) : Int :=
  Int.ofNat i - Int.ofNat ro - Int.ofNat ha - Int.ofNat ni

/-- 入力数が整合する場合、差は非負で自然数の差と一致する。 -/
theorem nonnegativeWhenCountsFit (i ro ha ni : Nat)
    (h : ro + ha + ni ≤ i) :
    0 ≤ taxablePassengers i ro ha ni := by
  have hInt : Int.ofNat ro + Int.ofNat ha + Int.ofNat ni ≤ Int.ofNat i := by
    simpa only [Int.natCast_add] using (Int.ofNat_le.mpr h)
  unfold taxablePassengers
  omega

/-- 普遍的境界: 控除後の数は元の旅客数を超えない。 -/
theorem neverExceedsTotal (i ro ha ni : Nat) :
    taxablePassengers i ro ha ni <= Int.ofNat i := by
  have hro : 0 ≤ Int.ofNat ro := Int.natCast_nonneg ro
  have hha : 0 ≤ Int.ofNat ha := Int.natCast_nonneg ha
  have hni : 0 ≤ Int.ofNat ni := Int.natCast_nonneg ni
  unfold taxablePassengers
  omega

/-- 普遍的境界: 控除合計が全体を覆えば 0 になる（vacuous でない碰撞）。 -/
theorem zeroWhenCountsExactlyCoverTotal (i ro ha ni : Nat) :
    i = ro + ha + ni → taxablePassengers i ro ha ni = 0 := by
  have hsum : Int.ofNat (ro + ha + ni) =
      Int.ofNat ro + Int.ofNat ha + Int.ofNat ni := by
    rw [Int.natCast_add, Int.natCast_add]
  have hInt (h : i = ro + ha + ni) :
      Int.ofNat i = Int.ofNat ro + Int.ofNat ha + Int.ofNat ni := by
    calc
      Int.ofNat i = Int.ofNat (ro + ha + ni) := congrArg Int.ofNat h
      _ = Int.ofNat ro + Int.ofNat ha + Int.ofNat ni := hsum
  unfold taxablePassengers
  intro h
  rw [hInt h]
  omega

/-- 普遍的単調性: 免税者が増えても課税旅客数は増えない。 -/
theorem monotoneInExemptions (i ro ha ni ni' : Nat) :
    ni <= ni' → taxablePassengers i ro ha ni' <= taxablePassengers i ro ha ni := by
  have hInt (h : ni ≤ ni') : Int.ofNat ni ≤ Int.ofNat ni' := by
    exact Int.ofNat_le.mpr h
  unfold taxablePassengers
  intro h
  have h' := hInt h
  omega

end JapanTaxLaw.TouristTaxTaxablePassengers
