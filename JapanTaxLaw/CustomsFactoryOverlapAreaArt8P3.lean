import JapanTaxLaw.TaxFinance

/-!
# CustomsFactoryOverlapAreaArt8P3 — 税関関係手数料令 第八条第三項第一号イ

Pinned source:
  Law id: 329CO0000000164 (税関関係手数料令)
  Revision: 329CO0000000164_20250401_507CO0000000141
  Raw snapshot SHA-256: 9ded2444572b362dfbadac27e0b9167f771fd6de961817bb0ced10f9110f83e8
  Normative unit: NORM|017e72f31783162efc1467f33b8b220f28029c2e6cf201b12fd03f0fc31fa8f5
  Source path: LawBody[2]/MainProvision/MainProvision[7]/Article:8/Article#8/
    Paragraph#3/Item#1/Subitem1#1/Subitem1Sentence/Sentence#1

Pinned sentence:
  「当該暫定措置法の承認を受けた工場の延べ面積と当該定率法の承認を受けた
  工場の延べ面積とを合算した面積（当該暫定措置法の承認を受けた工場の延べ
  面積及び当該定率法の承認を受けた工場の延べ面積に重複する区域の面積が含ま
  れている場合には、当該合算した面積から当該重複する区域の面積を控除した面積）」

Scope: only the area arithmetic named by this subitem. Inputs are natural-number
area units and the overlap is explicitly required to be no greater than either
factory area. No fee amount, approval condition, period, fee-table lookup, or
other subitem is modeled. The source gives no measurement unit here.
-/

namespace JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3

/-- The source's two factory floor areas and their common region. -/
structure Areas where
  provisionalArea : Nat
  tariffArea : Nat
  overlapArea : Nat
  overlap_le_provisional : overlapArea ≤ provisionalArea
  overlap_le_tariff : overlapArea ≤ tariffArea

/-- Combined area after subtracting a duplicated region, as in item イ. -/
def combinedArea (a : Areas) : Nat :=
  a.provisionalArea + a.tariffArea - a.overlapArea

/-- Independent algebraic form: keep the provisional area and add only the
non-overlapping part of the tariff area. -/
def independentCombinedArea (a : Areas) : Nat :=
  a.provisionalArea + (a.tariffArea - a.overlapArea)

theorem combinedArea_eq_independent (a : Areas) :
    combinedArea a = independentCombinedArea a := by
  simp [combinedArea, independentCombinedArea, Nat.add_sub_assoc, a.overlap_le_tariff]

theorem overlap_zero_is_sum (p t : Nat) :
    combinedArea ⟨p, t, 0, Nat.zero_le _, Nat.zero_le _⟩ = p + t := by
  simp [combinedArea]

theorem equal_factory_and_full_overlap (n : Nat) :
    combinedArea ⟨n, n, n, Nat.le_refl _, Nat.le_refl _⟩ = n := by
  simp [combinedArea]

end JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3
