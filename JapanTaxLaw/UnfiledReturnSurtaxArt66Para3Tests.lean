import JapanTaxLaw.UnfiledReturnSurtaxArt66Para3Spec

/-
# UnfiledReturnSurtaxArt66Para3Tests — kernel-decided boundary checks

All examples are closed Nat/Bool expressions discharged by `decide`, `rfl` or
by applying a universally kernel-checked theorem. Boundary categories:
zero, below-first-cap, at-first-cap, just-above-first-cap,
below-second-cap, at-second-cap, just-above-second-cap, far-above,
both rate modes (normal and five-point-reduced), and the strict
三百万円超 applicability threshold.
-/

namespace JapanTaxLaw.UnfiledReturnSurtaxArt66Para3

-- statutory constants
example : firstCap = 500000 := rfl
example : secondCap = 3000000 := rfl

-- strict applicability threshold (三百万円を超えるとき)
example : applies 2999999 = false := by decide
example : applies 3000000 = false := by decide
example : applies 3000001 = true := by decide
example : applies 10000000 = true := by decide

-- the three slices partition every base, at and around both boundaries
example := slices_partition 0
example := slices_partition 499999
example := slices_partition 500000
example := slices_partition 500001
example := slices_partition 2999999
example := slices_partition 3000000
example := slices_partition 3000001
example := slices_partition 10000000

-- statutory percentages and the five-point reduction
example : rate1 false = 15 ∧ rate2 false = 20 ∧ rate3 false = 30 := by decide
example : rate1 true = 10 ∧ rate2 true = 15 ∧ rate3 true = 25 := by decide
example (r : Bool) :
    rate1 r + (if r then 5 else 0) = 15 ∧
    rate2 r + (if r then 5 else 0) = 20 ∧
    rate3 r + (if r then 5 else 0) = 30 :=
  rates_drop_five r

-- weighted totals: 400万円 base → 500k×15% + 2.5M×20% + 1M×30% = 875,000
example : weighted 4000000 false = 875000 := by decide
example : weighted 4000000 true = 675000 := by decide
example : weighted 1000000 false = 175000 := by decide
example : weighted 1000000 true = 125000 := by decide

-- 第三項の金額 = weighted(加算後累積納付税額) − weighted(累積納付税額)
example : surtax 4000000 0 false = 875000 := by decide
example : surtax 4000000 1000000 false = 700000 := by decide
example : surtax 4000000 0 true = 675000 := by decide
example : surtax 4000000 1000000 true = 550000 := by decide

-- truncation at the one-yen boundary (integer-yen rounding is statutory-neutral here)
example : weighted 500000 false = weighted 500001 false := by decide
example : weighted 3000000 false = weighted 3000001 false := by decide

-- a cabinet-order deduction of 100万円 brings 400万円 below the threshold
example : applies (4000000 - 1000000) = false := by decide

-- independent-spec agreement, closed and universal
example : surtax 4000000 1000000 false = specSurtax 4000000 1000000 false := by decide
example (t p : Nat) (r : Bool) : surtax t p r = specSurtax t p r := agrees_surtax t p r
example (x : Nat) : slice1 x + slice2 x + slice3 x = x := slices_partition x

end JapanTaxLaw.UnfiledReturnSurtaxArt66Para3
