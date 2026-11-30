/-!
# UncollectedGasWeightTax — law 341CO0000000005 art.12(3)(ii) computable slice

Pinned sources:
  Law id: 341CO0000000005
  Revision: 341CO0000000005_20250401_507CO0000000006
  Article 12, Paragraph 3, Item 2, ItemSentence, Column 2, Sentence 1
  Normative unit: NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b

Verbatim 原文 needle (scoped Article 12, 821 chars, unique):
  「販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、当該課税石油ガスを石油ガスの充てん場から移出した日において適用された石油ガス税の税率により計算した金額」

Variable contract:
  uncollected/sales ratio num/den is an input; zero denominators are isolated
  undefined states returning 0. Both the weight proration and the tax-rate
  application use floor division. The tax rate is an input (the rate on the
  removal date is not derived here).

Out of scope: approval procedure, the first-item full-default case, excluded
exempt gas, other articles, and all legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.UncollectedGasWeightTax

/-- 領収不能割合を乗じて得た重量（分母 0 は未定義状態として 0）。 -/
def proratedWeight (weight : Nat) (num : Nat) (den : Nat) : Nat :=
  if den = 0 then 0 else weight * num / den

/-- 移出日に適用された税率により計算した金額（税率分母 0 も 0）。 -/
def taxAmount (weight : Nat) (num : Nat) (den : Nat)
    (rateNum : Nat) (rateDen : Nat) : Nat :=
  if rateDen = 0 then 0 else proratedWeight weight num den * rateNum / rateDen

example : proratedWeight 100 1 2 = 50 := by decide
example : proratedWeight 101 1 2 = 50 := by decide
example : proratedWeight 100 1 0 = 0 := by decide
example : taxAmount 100 1 2 5 100 = 2 := by decide
example : taxAmount 100 1 2 1 2 = 25 := by decide
example : taxAmount 100 1 0 1 2 = 0 := by decide
example : taxAmount 100 1 2 1 0 = 0 := by decide

end JapanTaxLaw.UncollectedGasWeightTax
