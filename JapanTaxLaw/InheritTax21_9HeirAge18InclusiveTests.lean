import JapanTaxLaw.InheritTax21_9HeirAge18InclusiveSpec

/- Kernel-decided boundary checks for 「贈与により財産を取得した者がその贈与をした者の推定相続人（その贈与をした者の直系卑属である者のうちその年一月一日において十八歳以上であるものに限る。）であり、かつ、その贈与をした者が同日において六十歳以上の者である場合には、その贈与により財産を取得した者は、その贈与に係る財産について、この節の規定の適用を受けることができる。」. -/
namespace JapanTaxLaw.InheritTax21_9HeirAge18Inclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 17 = false := by decide  -- threshold_below
example : inScopeBool 18 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 19 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 18 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 17 := by unfold inScope; decide  -- outside (Prop)
example : inScope 18 ↔ specInScope 18 := agree_scope 18
example (age : Nat) : inScope age ↔ specInScope age := agree_scope age

end JapanTaxLaw.InheritTax21_9HeirAge18Inclusive
