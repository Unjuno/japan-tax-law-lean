import JapanTaxLaw.AircraftFuelNetTaxSpec

/-!
# AircraftFuelNetTax tests — kernel-decided boundary examples

All examples are closed Nat equalities decided by the kernel (`by decide`).
No `omega`, no `simp`, no classical reasoning.

Boundary categories exercised:
  - zero:       a zero input (second = 0, or preceding = 0);
  - small_input: small positive operands (1..13);
  - saturation: underflow (preceding > second) floors to zero;
                identity (preceding = 0) returns the second amount.
-/
namespace JapanTaxLaw.AircraftFuelNetTax

-- 前号税額が零 → 納付すべき税額は第二号税額そのもの
example : netTaxAmount 0 0 = 0 := by decide
example : netTaxAmount 7 0 = 7 := by decide

-- 小さい正の入力 → 通常の差
example : netTaxAmount 5 2 = 3 := by decide
example : netTaxAmount 13 4 = 9 := by decide

-- 二回の号が等しい → 差は零
example : netTaxAmount 9 9 = 0 := by decide

-- 前号が第二号を上回る（零を下回る）→ 零に保守（saturating floor）
example : netTaxAmount 3 7 = 0 := by decide
example : netTaxAmount 1 13 = 0 := by decide

-- 独立 spec との一致は普遍定理 agreeNetTaxAmount が全入力で保証する。
example : netTaxAmount 5 2 = specNetTaxAmount 5 2 := agreeNetTaxAmount 5 2
example : netTaxAmount 3 7 = specNetTaxAmount 3 7 := agreeNetTaxAmount 3 7

end JapanTaxLaw.AircraftFuelNetTax
