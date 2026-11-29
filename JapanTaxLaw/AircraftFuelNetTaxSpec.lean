import JapanTaxLaw.AircraftFuelNetTax

/-!
# AircraftFuelNetTax spec — 独立な構造再帰による控除後金額の定式

Sources (pinned): law 347AC0000000007,
revision 347AC0000000007_20250601_504AC0000000068,
raw data/raw/347AC0000000007_20250601_504AC0000000068.law.json,
Article 14 Paragraph 1 Item 4.

Independent restatement (no implementation identifiers in the definition):
  前号税額が零なら第二号税額そのもの、
  第二号税額が零なら結果は零、
  双方が正なら両者を一つずつ減らして再帰する。
これは「控除した金額（零を下回る場合は零）」を引数構造のみで書き直した
もので、実装の `second - preceding` を使わない。普遍的な一致定理を
カーネルが検証する（有限例示による確認ではない）。
-/
namespace JapanTaxLaw.AircraftFuelNetTax

def specNetTaxAmount : Nat → Nat → Nat
  | second, 0 => second
  | 0, Nat.succ _ => 0
  | Nat.succ s, Nat.succ p => specNetTaxAmount s p

theorem agreeNetTaxAmount (second preceding : Nat) :
    netTaxAmount second preceding = specNetTaxAmount second preceding := by
  induction second generalizing preceding with
  | zero =>
      cases preceding <;> simp [netTaxAmount, specNetTaxAmount]
  | succ s ih =>
      cases preceding with
      | zero => simp [netTaxAmount, specNetTaxAmount]
      | succ p =>
          simpa [netTaxAmount, specNetTaxAmount] using ih p

end JapanTaxLaw.AircraftFuelNetTax
