import JapanTaxLaw.TaxFinance

/-!
# SequentialPriority — 優先順位に従う順次充当／控除

Pinned provisions state an ordered application: 「まず…の控除をし、次に…の
控除をする」, 「納期限の近いものから順次充当する」, 「最も前の年に生じた
損失の部分の金額から順次控除を行う」.
`exhaust budget claims` applies an available amount to claims in list order,
consuming each claim up to the remaining budget. The budget, the ordered list
and any exceptions are caller-established and NOT MODELLED.
Not legal advice.
-/

namespace JapanTaxLaw.SequentialPriority

def exhaust : Nat → List Nat → List Nat
  | _, [] => []
  | b, c :: cs => min b c :: exhaust (b - min b c) cs

def sumAmounts : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumAmounts xs

example : exhaust 100 [30, 50, 40] = [30, 50, 20] := by decide
example : exhaust 50 [30, 50, 40] = [30, 20, 0] := by decide

end JapanTaxLaw.SequentialPriority
