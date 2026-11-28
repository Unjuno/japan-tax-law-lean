import JapanTaxLaw.InheritTax21_9HeirAge18Inclusive

/-
# InheritTax21_9HeirAge18InclusiveSpec — independent spec for 相続税法 Num 21_9/1

Needle 「贈与により財産を取得した者がその贈与をした者の推定相続人（その贈与をした者の直系卑属である者のうちその年一月一日において十八歳以上であるものに限る。）であり、かつ、その贈与をした者が同日において六十歳以上の者である場合には、その贈与により財産を取得した者は、その贈与に係る財産について、この節の規定の適用を受けることができる。」.
The implementation uses `18 <= age`; this independent spec states the
statutory INCLUSIVE boundary as `18 <= age`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritTax21_9HeirAge18Inclusive

open JapanTaxLaw.TaxFinance

def specInScope (age : Nat) : Prop := 18 <= age

theorem agree_scope (age : Nat) : inScope age ↔ specInScope age := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritTax21_9HeirAge18Inclusive
