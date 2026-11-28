import JapanTaxLaw.LocalTax71_35AccumulatedTaxOver3MStrict

/-
# LocalTax71_35AccumulatedTaxOver3MStrictSpec — independent spec for 地方税法 Num 71_35/5

Needle 「第三項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累」.
The implementation uses `3_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `3_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax71_35AccumulatedTaxOver3MStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax71_35AccumulatedTaxOver3MStrict
