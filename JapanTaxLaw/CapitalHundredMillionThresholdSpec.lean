import JapanTaxLaw.CapitalHundredMillionThreshold

/-
# CapitalHundredMillionThresholdSpec — independent spec for 第五条（資本金一億円超）

Pinned source:
  Law id: 507M60000040031
  Revision: 507M60000040031_20260414_508M60000040042
  原文逐語: 「その設立の時における資本金の額又は出資金の額が一億円を超える法人（公益法人等（法人税法第二条第六号に規定する公益法人等をいう。次号及び第三号において同じ。）を除く。）」
  Normative unit: NORM|6a32cc38f4199ea1381c65580926a425fa5e0a8fef86225517e64d4347a89230

This module carries its OWN statutory constant `specThreshold : Nat := 100_000_000`
and expresses 「一億円を超える」 with a SUCCESSOR-SHIFTED comparison
`decide (succ (succ specThreshold) <= succ capital)`, a different surface
formula from the implementation's strict `<`. No implementation definition
appears inside the spec formula. The universal `agree_capital_threshold`
theorem is the ONLY bridge, kernel-reduced by definitional equality
(axiom-free).

Statutory literal 100,000,000 verified against 原文 (一億円). 円 is a unit,
not a statutory numeral.

Not modelled: other items of 第五条 and the substantive tax computation.
-/

namespace JapanTaxLaw.CapitalHundredMillionThreshold

def specThreshold : Nat := 100_000_000

def specExceeds (capital : Nat) (publicInterest : Bool) : Bool :=
  decide (Nat.succ (Nat.succ specThreshold) <= Nat.succ capital) && !publicInterest

theorem agree_capital_threshold (capital : Nat) (publicInterest : Bool) :
    exceedsThreshold capital publicInterest = specExceeds capital publicInterest := by
  unfold exceedsThreshold capitalThreshold specExceeds specThreshold
  rfl

example : specExceeds 100_000_001 false = true := by decide
example : specExceeds 100_000_000 false = false := by decide

end JapanTaxLaw.CapitalHundredMillionThreshold
