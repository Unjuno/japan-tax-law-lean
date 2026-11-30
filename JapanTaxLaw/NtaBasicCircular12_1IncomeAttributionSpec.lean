import JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution

/-!
# NtaBasicCircular12_1IncomeAttributionSpec — 帰属判定の独立仕様（実装定数を参照しない）
解釈資料レイヤー L4。独立仕様は実装の attributedOwner を参照せず、
場合分けを直接書き下す。
-/

namespace JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution

def specAttributed : Option Nat → Nat → Nat
  | some t, _ => t
  | none, n => n

theorem agree_attributed (t : Option Nat) (n : Nat) :
    attributedOwner t n = specAttributed t n := by
  cases t <;> rfl

example : specAttributed (some 7) 3 = 7 := by decide
example : specAttributed none 3 = 3 := by decide

end JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution
