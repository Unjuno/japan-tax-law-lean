import JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M

/-!
# InheritanceTaxArt21_7Bracket4M6M spec — 400万超600万以下の独立定式

Sources (pinned): law 325AC0000000073, revision 325AC0000000073_20260401_506AC0000000008.
Independent restatement: 帯域を「下限未満または上限超でない」の否定形で書く。
実装識別子を再利用しない。有限領域の kernel-decided 検査であり普遍的な定理ではない。
-/

namespace JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M

def specLo : Nat := 4000000
def specHi : Nat := 6000000

def specInBand (amount : Nat) : Bool :=
  (! (amount <= specLo)) && (! (specHi < amount))

example : specInBand 4000001 = true := by decide
example : specInBand 6000001 = false := by decide

def agreeInheritanceTaxArt21_7Bracket4M6M : Bool :=
  [0, 4000000, 4000001, 5999999, 6000000, 6000001].all (fun a =>
    inBand a == specInBand a)

example : agreeInheritanceTaxArt21_7Bracket4M6M = true := by decide

end JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M
