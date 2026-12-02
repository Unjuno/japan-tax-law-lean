import JapanTaxLaw.UnfiledReturnSurtaxArt66Para3

/-!
# UnfiledReturnSurtaxArt66Para3Spec — independent spec for 国税通則法 第六十六条第三項

Scope declaration (explicit, enforced by scripts/ci/spec_scope_map.py):
  law id 337AC0000000066, art. 66 (第六条 third paragraph), computable slice only.

Pinned source:
  Law id: 337AC0000000066
  Revision: 337AC0000000066_20261101_507AC0000000013
  原文逐語: 「三百万円を超える部分に相当する税額」「百分の三十の割合」
  Normative unit: NORM|4d079f4f8f01db3312c78e81e458245b272c0c68499a3ea4040bab2a4c2eb644

Independence: this module defines its OWN bracket boundaries from the kanji
numerals (五十万 = 5 × 10 × 10^4; 三百万 = 3 × 100 × 10^4), its OWN slice
function written as nested conditionals (the impl uses saturated subtraction
and `min`), and its OWN percentages. It reuses NO implementation definition
inside any `spec*` definition. The only bridges are the universal theorems
`agrees_slices`, `agrees_rates` and `agrees_surtax`, each kernel-checked.

The statutory five-point reduction is expressed here as `base - 5` rather
than as the impl's explicit reduced literals.
-/

namespace JapanTaxLaw.UnfiledReturnSurtaxArt66Para3

/-- 五十万円, rebuilt from the kanji numeral 五・十 with five decimal places. -/
def specFirstCap : Nat := 5 * 10 * 10 * 10 * 10 * 10

/-- 三百万円, rebuilt from the kanji numeral 三・百 with four decimal places. -/
def specSecondCap : Nat := 3 * 100 * 10 * 10 * 10 * 10

/-- Independent, conditional formulation of the three statutory slices. -/
def specSlice (index : Nat) (x : Nat) : Nat :=
  match index with
  | 0 => if x ≤ specFirstCap then x else specFirstCap
  | 1 => if x ≤ specFirstCap then 0
         else if x ≤ specSecondCap then x - specFirstCap
         else specSecondCap - specFirstCap
  | _ => if x ≤ specSecondCap then 0 else x - specSecondCap

/-- Statutory base percentages from 原文: 十五・二十・三十. -/
def specBaseRate (index : Nat) : Nat :=
  match index with
  | 0 => 15
  | 1 => 20
  | _ => 30

/-- その割合から百分の五の割合を減じた割合. -/
def specRate (index : Nat) (reduced : Bool) : Nat :=
  if reduced then specBaseRate index - 5 else specBaseRate index

/-- Independent weighted sum: rate first, then multiplication in reversed order. -/
def specWeighted (x : Nat) (reduced : Bool) : Nat :=
  specRate 0 reduced * specSlice 0 x / 100 +
  specRate 1 reduced * specSlice 1 x / 100 +
  specRate 2 reduced * specSlice 2 x / 100

/-- Independent third-paragraph amount. -/
def specSurtax (adjustedCumulative cumulativePaid : Nat) (reduced : Bool) : Nat :=
  specWeighted adjustedCumulative reduced - specWeighted cumulativePaid reduced

theorem spec_caps_verified : specFirstCap = 500000 ∧ specSecondCap = 3000000 := by
  unfold specFirstCap specSecondCap
  constructor <;> decide

theorem agrees_slice0 (x : Nat) : slice1 x = specSlice 0 x := by
  unfold slice1 specSlice
  rw [show firstCap = specFirstCap by rw [spec_caps_verified.1, firstCap]]
  by_cases h : x ≤ specFirstCap
  · simp [h, Nat.min_eq_left h]
  · have h' : specFirstCap ≤ x := by omega
    simp [h, Nat.min_eq_right h']

theorem agrees_slice1 (x : Nat) : slice2 x = specSlice 1 x := by
  unfold slice2 specSlice
  rw [show firstCap = specFirstCap by rw [spec_caps_verified.1, firstCap]]
  rw [show secondCap = specSecondCap by rw [spec_caps_verified.2, secondCap]]
  by_cases h1 : x ≤ specFirstCap
  · have hx : x - specFirstCap = 0 := by omega
    simp [h1, hx]
  · by_cases h2 : x ≤ specSecondCap
    · have hm : x - specFirstCap ≤ specSecondCap - specFirstCap := by omega
      simp [h1, h2, Nat.min_eq_left hm]
    · have hm : specSecondCap - specFirstCap ≤ x - specFirstCap := by omega
      simp [h1, h2, Nat.min_eq_right hm]

theorem agrees_slice2 (x : Nat) : slice3 x = specSlice 2 x := by
  unfold slice3 specSlice
  rw [show secondCap = specSecondCap by rw [spec_caps_verified.2, secondCap]]
  by_cases h : x ≤ specSecondCap
  · have hx : x - specSecondCap = 0 := by omega
    simp [h, hx]
  · simp [h]

theorem agrees_rate0 (reduced : Bool) : rate1 reduced = specRate 0 reduced := by
  unfold rate1 specRate specBaseRate
  cases reduced <;> decide

theorem agrees_rate1 (reduced : Bool) : rate2 reduced = specRate 1 reduced := by
  unfold rate2 specRate specBaseRate
  cases reduced <;> decide

theorem agrees_rate2 (reduced : Bool) : rate3 reduced = specRate 2 reduced := by
  unfold rate3 specRate specBaseRate
  cases reduced <;> decide

theorem agrees_weighted (x : Nat) (reduced : Bool) :
    weighted x reduced = specWeighted x reduced := by
  unfold weighted specWeighted ratioAmount
  rw [agrees_slice0 x, agrees_slice1 x, agrees_slice2 x]
  rw [agrees_rate0 reduced, agrees_rate1 reduced, agrees_rate2 reduced]
  simp [Nat.mul_comm]

/-- Universal, axiom-free impl/spec bridge for the whole normative operator. -/
theorem agrees_surtax (adjustedCumulative cumulativePaid : Nat) (reduced : Bool) :
    surtax adjustedCumulative cumulativePaid reduced =
    specSurtax adjustedCumulative cumulativePaid reduced := by
  unfold surtax specSurtax
  rw [agrees_weighted adjustedCumulative reduced, agrees_weighted cumulativePaid reduced]

end JapanTaxLaw.UnfiledReturnSurtaxArt66Para3
