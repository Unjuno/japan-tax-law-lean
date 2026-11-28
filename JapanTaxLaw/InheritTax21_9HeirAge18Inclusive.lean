import JapanTaxLaw.TaxFinance

/-
# InheritTax21_9HeirAge18Inclusive — pinned clause 「贈与により財産を取得した者がその贈与をした者の推定相続人（その贈与をした者の直系卑属である者のうちその年一月一日において十八歳以上であるものに限る。）であり、かつ、その贈与をした者が同日において六十歳以上の者である場合には、その贈与により財産を取得した者は、その贈与に係る財産について、この節の規定の適用を受けることができる。」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 21_9, paragraph 1.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|bfeec163e028a014baf0c08e2c41473a35ac7f29043c0b0b236dd8ab9e29b473.
原文逐語: 「贈与により財産を取得した者がその贈与をした者の推定相続人（その贈与をした者の直系卑属である者のうちその年一月一日において十八歳以上であるものに限る。）であり、かつ、その贈与をした者が同日において六十歳以上の者である場合には、その贈与により財産を取得した者は、その贈与に係る財産について、この節の規定の適用を受けることができる。」
Scope: ONLY the 十八歳以上 (heir aged 18 or over) INCLUSIVE age floor in 相続税法 art. 21_9(1) for the 直系卑属 gift-tax presumption. The 六十歳以上 donor age condition, the 推定相続人 status and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritTax21_9HeirAge18Inclusive

open JapanTaxLaw.TaxFinance

/-- 「十八歳以上」 — statutory threshold literal 18; INCLUSIVE boundary. -/
def inScope (age : Nat) : Prop := 18 <= age

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (age : Nat) : Bool := decide (18 <= age)

end JapanTaxLaw.InheritTax21_9HeirAge18Inclusive
